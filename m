Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6666.1796809667879283217
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:47:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=CWjqBjLj;
 spf=pass (domain: est.tech, ip: 52.101.65.51, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=plhKF3g8widJmsRBoecaptaHpVnxAxbjbzHVBsuIFxjVvCRH3nvt9BqysFbOfqA7/w5TlouduATrjguoXo14i1MOE1CodTZtIvAforNYdfsufnhaV4jEfUgmLRokVrP1dfKj5Y2A8wJFj802qYi5yFhYOt9byu6aIUcLVH5Hl1cAxM772lH8QJB20KspqgFnH0vcO+2iLE0dVw9xo7Fsi5dQ4cbZucm5z7U4M5Uk4N0Ee0pEr0fpxEZkB1f0DJKqR34W62IutbsMXmJrtm90lQqy+gspWVoMgJHp6KlQU7u9EGn9BCp5C6dxz3D20agV1xbi8Mxis8+1HpQrIAurKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YqkMH2lr97TirV6ZE21qBmKS+r9xb+JxhhGteGVQsu4=;
 b=WUy2rNa818vfHV2NQHmH0Gg6YJZ7DCRc6GU5anBzadBggLIVu2HGpYe5iR0iqLaojUmUvA3k6tVhMI1wHJ8Ra+HGAlNtKinzpeidXzO9yeLNzVkbrwKfZLct8Jl4hHnZTGJbYRQvNX9gUbuEKPEI/3MlOb6uk8qGTyrX+z4Xw5hvzuCWe39Pq7E86BMJpC/LMJKbWI0JsB7OViPkCWgY8BZ2YhkAQWAoO6ZEgzH/hCo7zx8YJxcx4Xkw/FTtVh2Ha3rcAVVtohjSIZFCNwKDaa3aDN51yim4H7JTE0EJIEtc0Phv6G3pIfeVz33qUyHcGk2ayMtpEeodtLkvmgk8iA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=YqkMH2lr97TirV6ZE21qBmKS+r9xb+JxhhGteGVQsu4=;
 b=CWjqBjLj3gqsWo5NZi0A8ULqfnJeJaBjcD8+lOHFpCfvIzBPcs1+pzKT+iEkrY6GT3f1Z/tmy/Iry/SBegDbd6JJTlkNxl/emc4BExzez56Mqt/mZjsRmf0KX3kpB1mbsf1zehEfJRaRpVW2FXas9d2kDYPYgIG5RJ/VkIV0QjOla8Fiz+CAIm2v1zfeMVM1yFlugliKJhYGd9l6uLN2tr/2/YLFv+v2Hk3WEQ730FgCUSwMg5Pcgwhhid00Htf+txouRlNZDl/bL67R2QV9U9PtAGYL+ZfO2J4b1ei6pFft+dv7BQ0087bLe4swe7k1FiXatOYcaId3RFZmY3YjHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB9P189MB1860.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 9 Dec 2026
 09:47:42 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 09:47:41 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 0/5] ptest-skip-executable: skip individual ptest executables with a reason
Date: Wed,  9 Dec 2026 10:47:35 +0100
Message-ID: <20261209094740.36789-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DUZPR01CA0258.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b5::18) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB9P189MB1860:EE_
X-MS-PublicTrafficType: Email
client-request-id: bdb1ddb3-e1fc-42ed-a13f-b72d7fdf31af
request-id: eb9be232-ea3c-49bd-8e05-08df55d9779e
X-MS-Office365-Filtering-Correlation-Id: eb9be232-ea3c-49bd-8e05-08df55d9779e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|18002099003|261102123227099003|56012099006|261026121527099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261022115727099003|10067099003|261009221227099003|261009223027099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: /8RhmQ9bUTZ6hWVljnV+DSa1dmla//2F7xrZof09CNXZ6YXWLZiXHZ4GSUlhDNhDmfBVCTgb7KeDCmGlSJN7Ma6nvgpclKhFjkI6j0j/bwoc7XSGgD/h+8JZfRIIZPBaNypPgVfI1UP8A0ZrwXB/DtGOGFKcx2mhfE8uG0vdWXUYg7HkAeSLS0AqN6ST3x1zxD3VUOpq0A+w1pc6JCTkRl/MtxeS6p0pOuBB4CgNLfupqTPjqnpYMz8bj2TRxKh1LYpBQCd1xw2A7qVdCMdrJ8CQ8flb0GjtVnAny6Qp6AQ/Pz81kQzI8B82k7lbn3D+16JdW0VF8mP9pi0J6i3uTQiuEtqSf1htwqEr87SiSvKZ38kx6FRCvKlEgqCBvx3o6nh/XY35+ziR5b9tFfsa8EbaP8xPTAwDzAfMAD5vO3GZ8lqvcUOVuaZo26virF4wtb3+oUDTNrhZzAukxVcKTD6DDwiPkZFw98zsIbZjg/+7PPQnKaElu4E/5T51IPB9WE0n2gHE+CGkzG4fzddI45/GzvUefQ3UnN/4F9Xbkvd7oFDW6A1Cs61JDrzjipT3voE6GrrvzoUgNIw9HWgwjBcY5C0Eix6lagGR4gBAs6Scxga2dYAfemvgC8QKXeoRBtG1x4mKXmGDDnsM8KIyHGsj6na/+PR6ddRTTPPqiB8=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(261102123227099003)(56012099006)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022115727099003)(10067099003)(261009221227099003)(261009223027099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?chozephpbtgaAb01IpXDSgAIHu9L6d8wXGayUh5oPK2VkaDTXe2XhvugEU3M?=
 =?us-ascii?Q?HYmD7t9YKcvQhqFitkohQ7qkNUE7NvJQUujMs3uTHPPD5beimoPRHkYJ9VZ8?=
 =?us-ascii?Q?KUg8BBBLjE7gOaOMygLo49M6ml2OSmoUDklcVtRkcobEHWAAXpr82z23ViBS?=
 =?us-ascii?Q?BMXdz5SaCoVfti5qvq+Sl5KJxEX2tQuXHaiQE/K0lYh7QHzYcd/ZizvVm/Je?=
 =?us-ascii?Q?7LbR4FNhd3JaHbHAfXgZc5dyPCoOBrMzf1g8Netahd9KVBoNzC54fMru5EMB?=
 =?us-ascii?Q?yDEbGMKlFUC4V6rEwK6netyB3M/0fpngaA2OG5Swy/j+p0xFOTr9aMXYRLBl?=
 =?us-ascii?Q?ByxnGolt64indR33YPg7dy2UqBWs7QO/uI1qHPw2R81P35Y5g8Pmc+EvNod4?=
 =?us-ascii?Q?QqjOeYt+Xa6wKhtPpnDkeSk2VZ5dd1fs3eFr6pe+HW+zcS7zCzig5EDjPXnS?=
 =?us-ascii?Q?t5bhJs+DJ1Dk/Iqw6VhyJuwakoQTsTE5vQHv5LcwPBrlAabIk7nn2EPbd1Hx?=
 =?us-ascii?Q?ld7T84AIL/9qS1kRMSygkgVlnjKAj2MACU6h707we9xff8HafpLV2p8JyraK?=
 =?us-ascii?Q?4r1Hp6qGa2ZHZNhYAIcu2XeJtn8UemYYebPMXRRJXzmcwAxyaC82ZEPPsGbU?=
 =?us-ascii?Q?C1hwrYbDXcfUd+WZXNJ9EOG3VcOfl1hT3Xp3mRtWjpJeIADcCZRxyvXXMfm3?=
 =?us-ascii?Q?FNtqyieSV/JbAyCwaqhEekzK11ckBGNWgC8IRslSAYqBXiXGnM8vgTuXTE6G?=
 =?us-ascii?Q?UGXN/XMZENIwX5WH0xMoxyRje6a637fUugOL0G7BdUxE+OT25QIzNQaFS6bv?=
 =?us-ascii?Q?YQZ7aJM7XJ1KaywV3dbQtpNrPmkr+Wmy4li2GLspnzVvQRbysr3WFwMu85io?=
 =?us-ascii?Q?pzmzjfE4Sv3/XQtu23e5lspO12Za841AkUcIgWP672RIALo3UgNd02H7K75T?=
 =?us-ascii?Q?QLSoodLC3ifgp+2dpVMVZ4jSKZIX8X91G3oGbS+q5Bq2W7RhQYclykifBClr?=
 =?us-ascii?Q?KKp9tfkb7TxHaqchYeDNgW5Lqhx+L2Zf2FCcQcwtgPGLE8X07eA2MvXJ2jT+?=
 =?us-ascii?Q?/llame1+/ZBpb8GzsEPbTCn331ESOMwATHUmhm4Ab6UviRJoX8hJrEXo5boz?=
 =?us-ascii?Q?TFJr14fgkaRnHYpzKRenSe0koBpA0Dj2SLz8HULFXDEh40Nxg9Uanfo+jd3j?=
 =?us-ascii?Q?Dvnr6O2mnhujt20jD74YdK/Qniw6Vfagse6yfGBjBDj+1/KBMfgr/K9OCj0f?=
 =?us-ascii?Q?UBpw0a8jMBajOh1TalbNh7Zoy64ltj4H3CKfsa1ACcoMjoZYW8FKvjj9F8Co?=
 =?us-ascii?Q?d90aZetYEuceFEFDrmCbhU3AaO4aIjK0JCev+JYaJnedAFj0NCQ0qSdRCSwH?=
 =?us-ascii?Q?f/GVvZRbrluCyWQwhCm2roR6cvLX/CVxllfGKPp+R3tsR9tdG2RPlCn/6QOl?=
 =?us-ascii?Q?q/HVYafAeB3tp0w82137oOZaIQksVkRNCuvdENmlviOjWoX5SAedtGHphcnH?=
 =?us-ascii?Q?vXoPuhz4zPjktTXV3sGf2P6Qsj1cZMBtXvH2Y/ekZiBy7r4OhRb9InP15zLU?=
 =?us-ascii?Q?VBVgCH2L7x907V1Q6GpGnKU+Gq81EIPruRRmdc+wX7/aMU0K0XKiy4el/IdS?=
 =?us-ascii?Q?H0huLH2N/yVmC6oSho6nTzxP9rZGLwn+eJ0+fE74ykXLZzUuHTSXkabI229E?=
 =?us-ascii?Q?834+VOk8nl0qK3nmSonxWLqttEAD69W3jTA/7VlfsWlAnFvU5JoN3NP/KLtG?=
 =?us-ascii?Q?54lSU+er0g=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: eb9be232-ea3c-49bd-8e05-08df55d9779e
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 09:47:41.4854
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fpWfIxf6yM0wUqQg/mr1PG7hD3oCWyKTVprKOZcU8+I355Gwi6dghZzML0/YrHkgm6w/zzJG7RABsb7OQCMSz9kDGz2NSUZ6qKysuSqnJnQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P189MB1860
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:47:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252355
Content-Type: text/plain; charset="utf-8"

Recipes skip unreliable ptests each their own way (sed loops, deleting
tests, patches); the reason is only a comment and skips silently break
when a test is renamed. This adds a ptest-skip-executable class with
PTEST_SKIP_EXECUTABLE[<test>] =3D "<reason>" and converts strace, elfutils
and libsoup. A skipped test is replaced by a script that exits 77 and
prints e.g.:
 =20
   delay.test: skipped by PTEST_SKIP_EXECUTABLE: Test not reliable under lo=
ad
 =20
A missing, non-executable or symlinked entry fails the build.
 =20
Changes since v1:
  - Moved out of ptest.bbclass into its own class, named after what it
    does, as it only suits executable tests run by a harness that treats
    exit 77 as SKIP. Other runners keep their native mechanisms (cargo
    RUST_TEST_ARGS, DejaGnu --ignore, pytest -k/--deselect).
  - PTEST_SKIP -> PTEST_SKIP_EXECUTABLE, PTEST_SKIP_DIR ->
    PTEST_SKIP_EXECUTABLE_BASEDIR.
  - The message no longer starts with "SKIP", so log parsers don't count
    it as an extra result.
  - strace: print the reasons from test-driver's per-test logs.
  - New: run-ptest in gnutls, libpam, libxcrypt, procps and wget now show
    the output of skipped tests; gnutls counts only result lines.
 =20
testimage on qemux86-64:
     strace     PASSED 1173  SKIPPED 352  FAILED 0
     elfutils   PASSED  262  SKIPPED  46  FAILED 0
     libsoup    PASSED   34  SKIPPED   3  FAILED 0
     gnutls     PASSED  379  SKIPPED  16  FAILED 0


Jaipaul Cheernam (5):
  classes/ptest-skip-executable: support skipping individual ptest
    executables
  strace: use ptest-skip-executable for the skipped ptests
  elfutils: use ptest-skip-executable for run-stackprof-system.sh
  libsoup: use ptest-skip-executable for the skipped ptests
  recipes: print the reason for skipped ptests in run-ptest

 .../ptest-skip-executable.bbclass             | 93 +++++++++++++++++++
 meta/recipes-core/libxcrypt/files/run-ptest   |  2 +-
 .../elfutils/elfutils_0.197.bb                | 13 +--
 meta/recipes-devtools/strace/strace/run-ptest | 11 +++
 meta/recipes-devtools/strace/strace_7.3.bb    | 21 ++---
 meta/recipes-extended/pam/libpam/run-ptest    |  3 +-
 meta/recipes-extended/procps/procps/run-ptest |  1 +
 meta/recipes-extended/wget/wget/run-ptest     |  2 +-
 meta/recipes-support/gnutls/gnutls/run-ptest  | 17 ++--
 meta/recipes-support/libsoup/libsoup_3.8.1.bb | 36 +++----
 10 files changed, 148 insertions(+), 51 deletions(-)
 create mode 100644 meta/classes-recipe/ptest-skip-executable.bbclass

