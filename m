Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.69])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10847.1796625142009222808
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 22:32:22 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=kLkwtiy/;
 spf=pass (domain: est.tech, ip: 52.101.66.69, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=POAxxgZLQ/U6n/BNyPp01vGbuzwrnNGup03VwDS26hJG14YPz9ykjsh0n6AZyL0ko9hJvtW2mMdquHwZ+Pth4qumvzBDfFU7ECL8Blm+ikba08rq/+OMZCQblEt0u7swUD+zBfGQK9i8HoMIyh/1o+1wPU8ZnJY19HxRmJzfiez2u/mFKeIqMQ+WmihLEbH3Rkh2K+Q6p18wWeSY1EQmyRY7UVutvRACPOhN2IS0nlcz0Xgt06Qa6qfZNO4WO+jYDJe7gSOj7xUNmxl6re4AjU7OC7pSKUuwIbYJjUomUmA9zCbiXOPqTJ7yAMNGJqF2Tsglbw/aEan9jKBTuCDv0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2FM2DmCKCAZAuM8nofT+P2G/tkErwnYCvSE3pWW7ZyQ=;
 b=FhTgmAwZaPfeRV5eBtM2ixZA/L5gAp82IPuC6+A7Gxzrwyg1QVnu9JjraBy5z8tvI67hjNcmeBSFDtTwm3yXYSRW4i33z2wUBe52agdj1sPeoj0tY6PwBsfvMzWtXuqvd9PcvZ7L1nUI7KThszqaDXPPbeT64vM1+OeicbE57kewR//uUErJNHozjMXfWMbPaZX8PPLFANdkC3IliO+vq/ggxXMoyHdQd+ASp+4CZnbcn6fVC7PkingN6S3tdoqakR21GlYF/mBihlWzCpGdBTbCASMDaJCeq23Xe7gdgKo/vDlpoxQy54QT9u0UQwrUn2MGsDKJsT4AxbSAEpGkyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2FM2DmCKCAZAuM8nofT+P2G/tkErwnYCvSE3pWW7ZyQ=;
 b=kLkwtiy/3q9+/Gw4X2wRY+X4a2W4DR+FPpSTs34H90b6MItIYfTSCzZ1OikJ0dNxA9by9/2ucC4JFbh9sfVI8Qat1qGjcznN502NdGhYSeN1boWNk5wSWyC0WqP4gBA1rZVIrcVUSxaDH0tYdZWgWEScLc339jM0o6tipoqvq1Kf+SjTFPz1MOpCd/CSS4/T+IjShhzlSFEEuVIrZwQUwlFaEqY7c1ZvvzUt7HaeGHRUwqr+79e97qaruNqO/lGmyz2g3Z7lexKtXqxA1H/Og/d2rihetRiwY/Ek8FmLQ48yxytJEMz3/JTExiViKwxzPWouwcEVoHf9EbMgbe8o8w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by FRWP189MB3453.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 7 Dec 2026
 06:32:17 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:32:17 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/9] Upgrades on 7th Dec
Date: Mon,  7 Dec 2026 07:32:05 +0100
Message-ID: <20261207063214.5535-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU7P191CA0025.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:54e::9) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|FRWP189MB3453:EE_
X-MS-PublicTrafficType: Email
client-request-id: cc2d1e16-d0a7-45ba-805d-59e8b82a6d1e
request-id: 9108f69f-c582-416b-2bd0-08df542bd698
X-MS-Office365-Filtering-Correlation-Id: 9108f69f-c582-416b-2bd0-08df542bd698
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|5023799004|11063799006|6133799003|18002099003|3023799007|56012099006|10067099003|261102124527099003|261102123227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026140227099003|261009221227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: uOVVHOOK2kRJMcqnC/C44G+1eQc7VGqhs4uFc+CaR64ibJNxpiNsIsPS8wfnSS7Z4lgb5SUMeFwULludskomZ8h/fUaT+HAbZo4utWxllvZ+BYKvz1LRwDRv4Juc4J+wsS9hM8n+M1J0PnIF2BxwsMO1fzSmnaPevLvBEK/tg9OrQ/TQnErB7OEy/jTQsqCvxNjSZaaE2Uydaq19vL1cKwhjVxadmix7i+TKp/GuVatPzwsSprHqn/50VG5M0RTcqHmz8OC/+qVuy9d1btlQTRt9pl7piBNKlY0+D4mGl/3TCVA7kh/4DeLd/zwA9xQgICUzb6YrmWXObaMTPogFlO1gGDnOVX1w+5jGrWHUjHBp5EWih0CaBUReWcRjFn9Xxw1KZTQhBdH1A3n0++EKq+9sNZGwRWwsPKUfX2tHvrmrcCjSlV8t+oErO0vHkBCu6aR0Mx1Eqla/tjym0jvLvUzzBSQUBA5p6PbHyCTA+4OXF2PXvfD33W6QebU8u3tK7Yc7MGFO0wvZQgbxrFTbqzQJxXVhhvmjVG0TJXdKdoWxCos0aNlAd5/0WpG8ud90wOUP6U1Noytepvd/YDSrH7Y1Jwy+PBiOEvPQ14OferxuY1Es5U6VLtxRdHCxUmy1C0gKZsOzYhWHe929v+RX3dkS0sOG1qkfCAYOG6m71xM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(5023799004)(11063799006)(6133799003)(18002099003)(3023799007)(56012099006)(10067099003)(261102124527099003)(261102123227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261009221227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?beJeLPoFbLovvnavhJeiuRjaJ+kDbuBOLOMDgrZiYbW09Aj+Ud9kJ95j6gll?=
 =?us-ascii?Q?HgAICp0onStA/KI1EG7rYDexF4J3Mdvtu2FkqqC5PD6/deg1aXoTEcbTV9Cs?=
 =?us-ascii?Q?owv80be0dj1DPDf4b4/+YDDEXY3evidsDAeg/7YedzdHkEoaDR1STwQvF0z4?=
 =?us-ascii?Q?cassROgHzW+JEGrPmQGxm0x3MEUBhvAofg+BcqUoQz3XafK2KFWFu1A8XTgS?=
 =?us-ascii?Q?kCWmoKekS8C4f4owGc+2j7e2r8djmucw6Ey5epPiqao8IUh66WWBw3UkTvpw?=
 =?us-ascii?Q?I9JZIoYCA8lk+bQF68CDC5pdwJIYSf/l2PtDe3S19jvvseiPkvQVknN5HLgi?=
 =?us-ascii?Q?9YsgIAsyYKnmXG2PbQ6TlQ/DitFTjMTUDbezGiAD0vTG7rwMqC5tQ0/SUvUI?=
 =?us-ascii?Q?gV3a55VsQ/k8CgsCiqHg+q+XLWxKJzAwTKGVkzDFFAigdxLTV6DKK5G7DKXu?=
 =?us-ascii?Q?TnPkJNz3EZV57PVWJpuAUmOTKBPibjZVwR8bfCw3YWuOlIhLwRr0Sgq+pVF0?=
 =?us-ascii?Q?SXXV+i5mIKmvDmJqj6V4590kH/kfHF7+SiQLfABb47sAH9SCG/fPCOfciBGG?=
 =?us-ascii?Q?kDALK9IE/TC0j6WWjWH4FlwsDUlWFPe3DfJ2jO6BS7sZzcW1MRFJ0tokWb7I?=
 =?us-ascii?Q?JB9WJHXFklt9L3UiW3G36bed/UGetO5ORCwdB1t9mYNxcFJ1nECV65ii91ea?=
 =?us-ascii?Q?y9miUrqH9dXDgxdjtiXjsC3Oz06RKZIePsqJOclHD+EFiz452zoek6VOgdIl?=
 =?us-ascii?Q?Q72lR3SaAj/578myMh8+X4e6dwLeLMQ3qje7U4c05fXFjl0o/8X4VD+37IJG?=
 =?us-ascii?Q?LDCfzc7iD20dpM9tA/SCF0/prn3w9I09MUW0Amq7iRvQoF3Pbtg3YZEe56o9?=
 =?us-ascii?Q?sCh7wLWTD8nOJ8/DHbqFNBQadLOvPUhwIb7KOyRS0t1tB4iRaeFj50TgExz1?=
 =?us-ascii?Q?P5McHsNSZQVBygTYifbD4xQXA1BwGipc89xp47eecmy+NYPpKA6oHtAggN4O?=
 =?us-ascii?Q?jM/uHfykc2pqdV8SxZTZphxVmB1QcT1f0nap4iTfY84vxO3q/THlBdW8x3eB?=
 =?us-ascii?Q?9kFSOWHHQA6Z+YmNC/9IxeC1sGezNvSnngTrxMl00e5N2+GUcERD/IG5r5u2?=
 =?us-ascii?Q?5uagLjpFeevJWmxiAXPNkIFYfuduIDIxNczRscIPbuckOCz7kn3lO/zOsTvz?=
 =?us-ascii?Q?Gn7Ng1/QPp0uZW9BOuEuPLgo+zMAbaDSUwt6bUdDaSjH7sS6KMTuZN7YgvMw?=
 =?us-ascii?Q?0YLafAd3wUx2qjQMd0AECsRbA1qNlblIJxdAvHhoidpJD19DtohswojSxwpH?=
 =?us-ascii?Q?Qkcz9HnGtJ7Mz41NWsJmjPNBCzZm33zeISQjKbDRbz7+XYV0cTUSmf8ABCpu?=
 =?us-ascii?Q?ysuLv7bGtHfD8cvWjDAokb/dS2xEK2XqBlCZRe+CKeroyhdCQjxPZ+a6Nh8x?=
 =?us-ascii?Q?voMfBb5xL746hnt5X23lh1+qsfIErAeyEGxikI5iV0c+rAOvFRlJWpewGdyX?=
 =?us-ascii?Q?zRlWodpj7hVxGcutqn+GOdnmfXyomLRKQYiuIa96xu3OJs6iRhgWINdspkOW?=
 =?us-ascii?Q?7nojxrQtqu5nvZnIrjde3I5NvWf7jRnXEiTC9u9yKUTfmBI3oHhOY/ML8zFe?=
 =?us-ascii?Q?dE4y1UYFuy7NM5+JwmUYByMywxQCDMlXKA86fwQ+Ic4S+FxBdB1kcWO5eN0L?=
 =?us-ascii?Q?uNmoCJEsElZ25XLXEe2jySa5ZyQb9RpDTUn/8Ig66T6wkKQXKQRG2xl/DiZ6?=
 =?us-ascii?Q?VbyOQfwp/w=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 9108f69f-c582-416b-2bd0-08df542bd698
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:32:17.3648
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XH2M2PNEUFPA2ZzpsJEDjquk1pJfeTBnJKUV+4t/lIE2L4b3NHkXjWIkWqgbwIFC9BkrhhEIjVryWT8F54gfWpGEcS6+86D5rl8fxaNI+2U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FRWP189MB3453
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 06:32:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252165


Jaipaul Cheernam (9):
  libslirp: upgrade 4.9.7 -> 4.9.8
  flex: upgrade 2.6.4 -> 2.7.15
  mpg123: upgrade 1.33.7 -> 1.34.0
  xz: upgrade 5.8.4 -> 5.8.5
  libksba: upgrade 1.8.1 -> 1.9.1
  puzzles: upgrade to 8291b0109dbc5d67042dea5b280dbb9905466bc1
  mobile-broadband-provider-info: upgrade 20251101 -> 20261111
  libffi: upgrade 3.8.2 -> 3.8.3
  rpm-sequoia-crypto-policy: upgrade to
    e8bf08b2eb8b9ad6dddd2090e2aad54fdb6d2103

 ...obile-broadband-provider-info_20261111.bb} |  2 +-
 .../{libslirp_4.9.7.bb =3D> libslirp_4.9.8.bb}  |  4 +-
 ...directives-if-gen_line_dirs-is-false.patch | 32 ---------
 ...01-Match-malloc-signature-to-its-use.patch | 25 -------
 ...uild-Support-ac_-cv_-build_prog_cc_s.patch | 52 --------------
 ...SE_SYSTEM_EXTENSIONS-in-configure.ac.patch | 32 ---------
 ...-missing-parser-scanner-dependencies.patch | 51 --------------
 ...et-for-building-tests-without-runnin.patch | 28 --------
 .../flex/flex/check-funcs.patch               | 67 -------------------
 .../flex/{flex_2.6.4.bb =3D> flex_2.7.15.bb}    | 22 +++---
 .../rpm-sequoia-crypto-policy_git.bb          |  2 +-
 .../xz/{xz_5.8.4.bb =3D> xz_5.8.5.bb}           |  2 +-
 .../{mpg123_1.33.7.bb =3D> mpg123_1.34.0.bb}    |  2 +-
 meta/recipes-sato/puzzles/puzzles_git.bb      |  2 +-
 .../{libffi_3.8.2.bb =3D> libffi_3.8.3.bb}      |  2 +-
 .../libksba/ksba-add-pkgconfig-support.patch  |  2 +-
 .../{libksba_1.8.1.bb =3D> libksba_1.9.1.bb}    |  4 +-
 17 files changed, 23 insertions(+), 308 deletions(-)
 rename meta/recipes-connectivity/mobile-broadband-provider-info/{mobile-br=
oadband-provider-info_20251101.bb =3D> mobile-broadband-provider-info_20261=
111.bb} (91%)
 rename meta/recipes-connectivity/slirp/{libslirp_4.9.7.bb =3D> libslirp_4.=
9.8.bb} (86%)
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-Emit-no-line-direc=
tives-if-gen_line_dirs-is-false.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-Match-malloc-signa=
ture-to-its-use.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-ax_prog_cc_for_bui=
ld-Support-ac_-cv_-build_prog_cc_s.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-build-AC_USE_SYSTE=
M_EXTENSIONS-in-configure.ac.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-build-tests-add-mi=
ssing-parser-scanner-dependencies.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/0001-tests-add-a-target=
-for-building-tests-without-runnin.patch
 delete mode 100644 meta/recipes-devtools/flex/flex/check-funcs.patch
 rename meta/recipes-devtools/flex/{flex_2.6.4.bb =3D> flex_2.7.15.bb} (77%=
)
 rename meta/recipes-extended/xz/{xz_5.8.4.bb =3D> xz_5.8.5.bb} (97%)
 rename meta/recipes-multimedia/mpg123/{mpg123_1.33.7.bb =3D> mpg123_1.34.0=
.bb} (96%)
 rename meta/recipes-support/libffi/{libffi_3.8.2.bb =3D> libffi_3.8.3.bb} =
(93%)
 rename meta/recipes-support/libksba/{libksba_1.8.1.bb =3D> libksba_1.9.1.b=
b} (92%)

