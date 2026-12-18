Received: from DU2PR03CU002.outbound.protection.outlook.com (DU2PR03CU002.outbound.protection.outlook.com [52.101.65.24])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9795.1797597960618508275
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 04:46:01 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=xGc4bRhf;
 spf=pass (domain: est.tech, ip: 52.101.65.24, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PHnvByIyhdvIngYI9IVO0ucaRKqlXQ8pK88jsAHN7MaAc1V1Qexkle56VpfmHpjyHFW3MQ6hpCsxQs58sxEsi2mKpoJgjBmAH72H8yhzE2/c3MbXbXO1rg/camZloVq/xRP+9JXnVKOlPsolUmGA/S8AzXpFubQCEtjo81uNfxorhkhwSeByU7Ez8dNcYZox8b+HSWFNSp0nD0JaudEftQUBzPPWanbQNP1GnS1xGUt0bBgvGtsvw8VqNLVYZqoVkOxG7v1IZ9E0Zr3IY5lFKqhUyKE/Qy+LZxRCPrYMtKiC6OCxYnrkWrgFdO7jvZ55ISdQI0MACCSVyW+oJzfDuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MtF9ujlM4dRKfsPfFivNHZCL3xj9U1kYcQNqeThWg6g=;
 b=lXIj2IJuTPoGDBXmvwHuYaffz3rC8om/eqXhZ6TlhjwUWxqsOcmCWBWCqMFf4IXemfkRK/GgjT+3tiCHjPHOj2vsoLaWBRdyKeihRWGrDDmOODvm9PfMB1J8ZeDNmT0St1BtrIQ94mMFHzeV90SZXSZQhXUSzHELnIxuB+OYEtdfZJ17wnzWRR5skTqkTDSk2xmRHxMNi1FSa9QueGeA8SKV5vyHxZ5AonQez6Xm5MjisfKbMNxnj0ezDAGPYvon0cZMj0f39ZxfQ/6GFpLQYGtKfYNq5hCMbII0OdCej+lKXqBW9YIlS+fnYsv3qHCSjgXX30G6wvOcXA7pYDkwYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MtF9ujlM4dRKfsPfFivNHZCL3xj9U1kYcQNqeThWg6g=;
 b=xGc4bRhf0wo4FdKDwrm5tN5p43ZH57Arc6vMlrndYFSyt1dNdiTagPAGeI4Rw4RWwX4bGxARlOGMzA4LS4FPbcP+RykXwEVfE60FrcwCQO+qJVUBcjg46NTBaXvUSQQOYzLvb1J5WUrzG68LOw298e23JB1ZtDx4XBKnNWVLxu3/HpbbTG/mTtk8lTfpXcjQP9vuyG22dQWriWP+zgVjGtCt77+OZy5lGXMh6LkUZ7+40ixpkKBg0HsBiAxf7JZETn7yXjdD+2Y6JwFmFq2RUlccMzNO3B7Op+9uguwhw9+f+jDDqgmpQB4cqp7zA3aUsuP+dAnAnEJqQ/ivyjqA7g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB1939.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 12:45:56 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:45:56 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [scarthgap][PATCH 6/8] util-linux: upgrade 2.39.3 -> 2.39.4
Date: Fri, 18 Dec 2026 13:45:16 +0100
Message-ID: <20261218124518.54785-7-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
References: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: DU7P194CA0001.EURP194.PROD.OUTLOOK.COM
 (2603:10a6:10:553::16) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB1939:EE_
X-MS-PublicTrafficType: Email
client-request-id: 786c3f44-f8a1-42ea-9989-28986e455d0a
request-id: c3c3e85a-3502-48f0-e5bb-08df5d04dc49
X-MS-Office365-Filtering-Correlation-Id: c3c3e85a-3502-48f0-e5bb-08df5d04dc49
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|10067099003|260925021311599003|261026121527099003|260925022911599003|260925021911599003|261009223027099003|261102123227099003|261013131602099003|261022075727099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: YztR1IrcT4w9mRbZGhZsJRsqxzom4ea6zFiJp+hB5vTlBN18Tx1lMqtBA+1X1WKPQ9ei43dACCXG0DTV8assY8RlkMO9Fo4Cga+BwlL6mG4s3zfJ3I0XEmMfLzqNOEL9gjtF31dbicMFgeB0Sd9Cqe7qWCZ2L46oq0/XjUsF+H1HmKyov0KXLe7nc9J4EoCZdqHvac10g3sRRaS/zJ4B9Wx7WoOuGJjNot0Djq6C+ZqFSm2XNbMcDxyHwpYwE5N0KZ+xRvseklaM8O3tlXpA3tebQae9Ol+Oa+6BTAC+RKWmk9o3n1YI2CdTj3TV+VCrOoBKjy6+GclzPYZl+or56Rmi1Kx0hdg6ptheV0v1URgQiiUMV2zCiB+xOIo0TrHA7Q/3e1wfukPlEFBGHcqrCMGwTmOp45fsua8JhyYclPQnW9mXN0Yjr79qcQtNAg5m//M7AWEkuu62r0V2rPMlkwvRDYbyNhJHGBVTysf1nITMWQbO50/Dv2Zo1C5iBr0AaHJztII/pucA2H+mvvLEBXc5JpiowTH1PyJkz9sYJvo+2JzXGc6/gg3G/irhz/FD/G7QxMKaqHyj7zGksZiioZeIUSbqdpmvm/U7m4NL+Z+3DNoYM7XGBGa5ULZxZfed
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(260925021311599003)(261026121527099003)(260925022911599003)(260925021911599003)(261009223027099003)(261102123227099003)(261013131602099003)(261022075727099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?omHbQZV3/Tuk/AYwNRJ7EZVuKvwTPruQQd2G68drcW+36nN+wbVZMPi6kHkv?=
 =?us-ascii?Q?NdxNxUEOpsv8X0ldXlLdFr9TL3FG480d3qdAKn872fDg9PkNxbUniywLQZnr?=
 =?us-ascii?Q?69Ka2IkTNtPPq/8PnLi1BdEyqHjChZM8RcWZCWty2fMr8OJDn/01IyGsIIZw?=
 =?us-ascii?Q?ysjShsxt/ySCyPMSeSsnpIYDjk409vLX9fOB64eRKYQ5OCxg1V5LKtzUOekp?=
 =?us-ascii?Q?IdF6kOsc0YT/15OjyPr4XPoPWdmPeuVFB0KiTWIG0ZNddXbRQXZMx0XTdaVU?=
 =?us-ascii?Q?CvB8nvQbk2Mz5Q5QN8YUD9ZErvAVr7f/MSHsXi7OracN/4o4HwVizi5Z/cyy?=
 =?us-ascii?Q?tE+AjaZYbvfN8t0VQR7YdEqBKAGB/hpHx6T+5pYJb/Ay3m7VFFpZQTUGmSlT?=
 =?us-ascii?Q?C1nB8SbGukNieU//9tpKp2lXf4jkHFzeL5B49gNEcIgDw9YAL/LYU8kK7J7O?=
 =?us-ascii?Q?O15LIHXYXYRNg/T9cHnxxKeT24xBHnDfHtBPS9rYuzIKHdrIbL9km2/h7CcY?=
 =?us-ascii?Q?vMcyjxaW774+907U048+meLuUkMSy0QnL0Nc+k0tNePALsJLjrJDJqxpT4jh?=
 =?us-ascii?Q?vX9t11qHw2Vw2Ln8FC59lOFENC7u/NpKRjv0skYsMukCdC7sxzhh04qz1S2z?=
 =?us-ascii?Q?hU+oeH+GLkjly26QrIrtbikxzzd/bBW7Ze6x3cMXliPNUd0L3A2H54hWqTpy?=
 =?us-ascii?Q?Ho6JHbDzDbR+9N97KDVDTLRhFgcI/l0fy/cH20NCK69DpSfMAvmSiz9zU2Ho?=
 =?us-ascii?Q?O9UV6swvQAJUA+9XTpUXjZeNUpPd9aIcA1LPdhYJyilSgN40iBxr9IquG7Yo?=
 =?us-ascii?Q?yVfW9P3z3yzt8GIJ3WhU8f7fPKfHQIxTzd42j/r838ptdT5+4KsNM7usz8UU?=
 =?us-ascii?Q?HQcQNq1oMVMXH6QvPXublJ8vyodY8BjYZvwivSJPS+HoEvnZ4yoA7Jpcs6uw?=
 =?us-ascii?Q?dMO7ecqrF11iPc76RJJMkYRKQns+dC7glGvKVC8HCk15l+ff+zmCZrm54quA?=
 =?us-ascii?Q?SUUe1cmQdRAI+AMXlJpyjP1GEJRsU88LU3xLmw9H86XAFBEy5OvUKyds8YGX?=
 =?us-ascii?Q?w5Cact2vk4Y4XE2zLkRdVFrWXH9e49KgQhCj4WRetTanplyokyZH73GrDio9?=
 =?us-ascii?Q?3ZTJgT3y1J+GUsQtz8P1T/aNQulj5ouVouwOYAD9YoZq2lD2JvWTV9B1Ce0i?=
 =?us-ascii?Q?TI6CDFP5fKtqPuW2t+coO8Ec4f4rgs17dQ94GMtKErL843dJ/CghC2fnRXDP?=
 =?us-ascii?Q?7Wlvi+xigPYDBk0x+p9kru8emnrkb2Ps3XehIu4jGAB/gPRMY/0bE2/16lWE?=
 =?us-ascii?Q?fkPlfbYo4su7Ml3fNXR+mh8lel6vARm5Vg08PUWF3/zGVuzn1v0eBQxY+0EL?=
 =?us-ascii?Q?83FTAAMZ7+aPhO/PETs4PlY5wQ7XDl6MGEQwyj3ylpJ3+AC+YR2wFtcRhLrU?=
 =?us-ascii?Q?Dk1Ax/1fxW9B8bmmpKoB+AUe1bkvEFPrXH5HKtrH8dOPmvAGEaNavd92FT8s?=
 =?us-ascii?Q?CaZSWT3UB8QM4bsFLveRYxNJYeFbYt7V/NhR8TCGRFxKWB9keenpwmZbFgXM?=
 =?us-ascii?Q?B6AapfqAiZ6CFmQZS5bdY9TFk5IEUHJacAXGfnkP6qjSUw+nogBQD/mOmG0c?=
 =?us-ascii?Q?1o8S6TmoYOlhwGMVfkkua0HdzIjzesLmVOomvHzVB1D+Jc2Z7Qn4Ohv4iLV2?=
 =?us-ascii?Q?wLF2rJLvEuhLi1+l/SINR+tc1x81E85doENbOI3l526TDJkG0Asst6J29bsX?=
 =?us-ascii?Q?CbOMAOutyQ=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: c3c3e85a-3502-48f0-e5bb-08df5d04dc49
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 12:45:56.8457
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Y7AKKKUzE59Leu/mgNX7AMPLB6V5v1J+M3ZI00qyoffGySWch8E9UI++guEfhkhshOE9/ESDDrC4ocqzwB0eMrqmbCpZXYp3z7eRoHRZBU4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB1939
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 12:46:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253296
Content-Type: text/plain; charset="utf-8"

Drop patches included in the release:
  - CVE-2024-28085-0001.patch
  - CVE-2024-28085-0002.patch

Keep CVE-2024-28085-0003.patch, not included in the release.

Release information: [1]

This release fixes CVE-2024-28085. The wall command does not filter
escape sequences from command line arguments.

Changes between v2.39.3 and v2.39.4:

build:
   - only build test_enosys if an audit arch exists
dmesg:
   - -r LOG_MAKEPRI needs fac << 3
   - correctly print all supported facility names
   - only write one message to json
   - open-code LOG_MAKEPRI
jsonwrt:
   - add ul_jsonwrt_value_s_sized
libblkid:
   - Check offset in LUKS2 header
   - topology/ioctl correctly handle kernel types
libmount:
   - don't initialize variable twice (#2714)
   - make sure "option=3D" is used as string
libsmartcols:
   - drop spourious newline in between streamed JSON objects
   - flush correct stream
   - only recognize closed object as final element
wall:
   - fix calloc cal [-Werror=3Dcalloc-transposed-args]
   - fix escape sequence Injection [CVE-2024-28085]
tests, docs and translation updates

[1] https://www.kernel.org/pub/linux/utils/util-linux/v2.39/v2.39.4-Release=
Notes

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...2.39.3.bb =3D> util-linux-libuuid_2.39.4.bb} |  0
 meta/recipes-core/util-linux/util-linux.inc   |  4 +--
 .../util-linux/CVE-2024-28085-0001.patch      | 36 -------------------
 .../util-linux/CVE-2024-28085-0002.patch      | 34 ------------------
 ...l-linux_2.39.3.bb =3D> util-linux_2.39.4.bb} |  0
 5 files changed, 1 insertion(+), 73 deletions(-)
 rename meta/recipes-core/util-linux/{util-linux-libuuid_2.39.3.bb =3D> uti=
l-linux-libuuid_2.39.4.bb} (100%)
 delete mode 100644 meta/recipes-core/util-linux/util-linux/CVE-2024-28085-=
0001.patch
 delete mode 100644 meta/recipes-core/util-linux/util-linux/CVE-2024-28085-=
0002.patch
 rename meta/recipes-core/util-linux/{util-linux_2.39.3.bb =3D> util-linux_=
2.39.4.bb} (100%)

diff --git a/meta/recipes-core/util-linux/util-linux-libuuid_2.39.3.bb b/me=
ta/recipes-core/util-linux/util-linux-libuuid_2.39.4.bb
similarity index 100%
rename from meta/recipes-core/util-linux/util-linux-libuuid_2.39.3.bb
rename to meta/recipes-core/util-linux/util-linux-libuuid_2.39.4.bb
diff --git a/meta/recipes-core/util-linux/util-linux.inc b/meta/recipes-cor=
e/util-linux/util-linux.inc
index 66616f0652..162c433aa2 100644
--- a/meta/recipes-core/util-linux/util-linux.inc
+++ b/meta/recipes-core/util-linux/util-linux.inc
@@ -40,8 +40,6 @@ SRC_URI =3D "${KERNELORG_MIRROR}/linux/utils/util-linux/v=
${MAJOR_VERSION}/util-lin
            file://avoid_parallel_tests.patch \
            file://0001-login-utils-include-libgen.h-for-basename-API.patch=
 \
            file://fcntl-lock.c \
-           file://CVE-2024-28085-0001.patch \
-           file://CVE-2024-28085-0002.patch \
 	   file://fstab-isolation.patch \
            file://sys-utils-hwclock-rtc-fix-pointer-usage.patch \
            file://CVE-2025-14104-01.patch \
@@ -66,4 +64,4 @@ SRC_URI =3D "${KERNELORG_MIRROR}/linux/utils/util-linux/v=
${MAJOR_VERSION}/util-lin
            file://CVE-2026-53615.patch \
            "
=20
-SRC_URI[sha256sum] =3D "7b6605e48d1a49f43cc4b4cfc59f313d0dd5402fa40b96810b=
d572e167dfed0f"
+SRC_URI[sha256sum] =3D "6c4f8723dafd41c39d93ecbf16509fc88c33cd5bd3277880ae=
5a1d97a014fd0e"
diff --git a/meta/recipes-core/util-linux/util-linux/CVE-2024-28085-0001.pa=
tch b/meta/recipes-core/util-linux/util-linux/CVE-2024-28085-0001.patch
deleted file mode 100644
index af39931b3f..0000000000
--- a/meta/recipes-core/util-linux/util-linux/CVE-2024-28085-0001.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From 07f0f0f5bd1e5e2268257ae1ff6d76a9b6c6ea8b Mon Sep 17 00:00:00 2001
-From: Karel Zak <kzak@redhat.com>
-Date: Wed, 17 Jan 2024 12:37:08 +0100
-Subject: [PATCH] wall: fix calloc cal [-Werror=3Dcalloc-transposed-args]
-
-term-utils/wall.c:143:37: error: xcalloc sizes specified with sizeof in th=
e earlier argument and not in the later argument [-Werror=3Dcalloc-transpos=
ed-args]
-  143 |         buf->groups =3D xcalloc(sizeof(*buf->groups), buf->ngroups=
);
-      |                                     ^
-term-utils/wall.c:143:37: note: earlier argument should specify number of =
elements, later size of each element
-
-Signed-off-by: Karel Zak <kzak@redhat.com>
-
-CVE: CVE-2024-28085
-
-Upstream-Status: Backport [https://github.com/util-linux/util-linux/commit=
/07f0f0f5bd1e5e2268257ae1ff6d76a9b6c6ea8b]
-
-Signed-off-by: Soumya Sambu <soumya.sambu@windriver.com>
----
- term-utils/wall.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/term-utils/wall.c b/term-utils/wall.c
-index 377db45..85c006a 100644
---- a/term-utils/wall.c
-+++ b/term-utils/wall.c
-@@ -135,7 +135,7 @@ static struct group_workspace *init_group_workspace(co=
nst char *group)
-
-	buf->requested_group =3D get_group_gid(group);
-	buf->ngroups =3D sysconf(_SC_NGROUPS_MAX) + 1;  /* room for the primary g=
id */
--	buf->groups =3D xcalloc(sizeof(*buf->groups), buf->ngroups);
-+	buf->groups =3D xcalloc(buf->ngroups, sizeof(*buf->groups));
-
-	return buf;
- }
---
-2.40.0
diff --git a/meta/recipes-core/util-linux/util-linux/CVE-2024-28085-0002.pa=
tch b/meta/recipes-core/util-linux/util-linux/CVE-2024-28085-0002.patch
deleted file mode 100644
index a2b914d580..0000000000
--- a/meta/recipes-core/util-linux/util-linux/CVE-2024-28085-0002.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From 404b0781f52f7c045ca811b2dceec526408ac253 Mon Sep 17 00:00:00 2001
-From: Karel Zak <kzak@redhat.com>
-Date: Thu, 21 Mar 2024 11:16:20 +0100
-Subject: [PATCH] wall: fix escape sequence Injection [CVE-2024-28085]
-
-Let's use for all cases the same output function.
-
-Reported-by: Skyler Ferrante <sjf5462@rit.edu>
-Signed-off-by: Karel Zak <kzak@redhat.com>
-
-CVE: CVE-2024-28085
-
-Upstream-Status: Backport [https://github.com/util-linux/util-linux/commit=
/404b0781f52f7c045ca811b2dceec526408ac253]
-
-Signed-off-by: Soumya Sambu <soumya.sambu@windriver.com>
----
- term-utils/wall.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/term-utils/wall.c b/term-utils/wall.c
-index 85c006a..0212c03 100644
---- a/term-utils/wall.c
-+++ b/term-utils/wall.c
-@@ -328,7 +328,7 @@ static char *makemsg(char *fname, char **mvec, int mve=
csz,
-		int i;
-
-		for (i =3D 0; i < mvecsz; i++) {
--			fputs(mvec[i], fs);
-+			fputs_careful(mvec[i], fs, '^', true, TERM_WIDTH);
-			if (i < mvecsz - 1)
-				fputc(' ', fs);
-		}
---
-2.40.0
diff --git a/meta/recipes-core/util-linux/util-linux_2.39.3.bb b/meta/recip=
es-core/util-linux/util-linux_2.39.4.bb
similarity index 100%
rename from meta/recipes-core/util-linux/util-linux_2.39.3.bb
rename to meta/recipes-core/util-linux/util-linux_2.39.4.bb
