Received: from DUZPR83CU001.outbound.protection.outlook.com (DUZPR83CU001.outbound.protection.outlook.com [52.101.66.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8185.1796390985280311916
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:29:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=ABXJ/tpe;
 spf=pass (domain: est.tech, ip: 52.101.66.42, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V0nrPkkLplNevJ408N775dMqxUmvZk7vJWzjVqDMnOPdF02DAiVKn3ihVmJWUj0xGR0gjCX4P71vviYuTRqZ6UyLNcWZ/d5ti7bNism7t1kE7sceA78QQg+PY2k3N/QRzdtQ4UdyZ51u3eKKuCDyuIxMX2hAdRHJaZhVTh2z94/8xca+CwFxFtbGIpSOVjfVmjdtlCTUWDk1rQQYzIP9pJyaoU+XAqHN79quLzc8Yd5MjeqhmT7J65kMhNJ61whnPaUN5YFnZXhU4/+0MTNm55sCVFvt2hZ8BXabG6NxsyAZQx5tD94M3xY2IBbMCu9BArLjrr67n2f2rOLeSa2PKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9BIjliWZH6iVXxDKUa3rIJyjdXpf8jXQi6vUrJfHwzA=;
 b=HlHhWoFAWrexcAac6LxvWjmLSOOPAtq6SoXwwMj50prcm/ZKcAUUl6EIIyIgdwBE2PTxzasWZ8jgcJHD4GcplGtfTXgJ/+1NDruRLPai0mak3mD5qso12YO+L0nfCdjSTWIEpWvIvIWfZyty8xvwc0D+i/y6crytoBVq/Z1jgGzuXeuxccOWrYm2i1HNo+jNSCf/qGqszSc9g+uhE3qLGj6Hw28JeOXRdcQuYUQe7vQ059uuVVlgCF0tui246kUYCBfD5NDr9BtmuEbhWgsqBxCUxtx+ohNStKhpJfrrR7lyXp96glyX6Ejf0QznG16vXia9KaFtMKVAU/4yLH1lbg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9BIjliWZH6iVXxDKUa3rIJyjdXpf8jXQi6vUrJfHwzA=;
 b=ABXJ/tpe0nxLKUsHKSA4T0UrvOsW4c48gIVssv2L6Xy5qMOOceLsI3ZvnuKOgTgYZDKZtrVXsaSawfHO0LhS51zB8Lq81nBe478O1RgCxEWgMPqrkPu3Lfs0NApgqaYKvyCYC6lwuX/iLe07/Y5UtWMxwtFc2ujCfNZmGQu0MpfSsUtXbIBFgS4tqcHHTgPejuJ9Q2rNdYRI565eCnqVFgw3M8KKVeEGyJpTNpYVdWoGkmYANt3YtzHbuBB4jB+yAaflL+ucCyZJiHuXwZqfDQUa91o/wFMB7R5FWN02mSnP92EVeH2Br7R4P2OHJRJhgwAdnuegpyNPvLe9bK0mjw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS8P189MB2529.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:637::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 13:29:45 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 13:29:45 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/3] openssh: drop banner.sh debug logging patch
Date: Fri,  4 Dec 2026 14:29:37 +0100
Message-ID: <20261204132938.89486-3-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261204132938.89486-1-jaipaul.cheernam@est.tech>
References: <20261204132938.89486-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0697.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:37b::12) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS8P189MB2529:EE_
X-MS-Office365-Filtering-Correlation-Id: cf609b34-6435-4dbe-cd1d-08df520aa929
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|12006099003|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261022075727099003|261022115727099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: YD2DQaMsFDmJdKuQjbN9qX+/XPuoMl+/8/Mnk/9WcyTqKlDG9Zq0vOnXc8JRztssc+bsdxPc8+ylutdWc9Q2WvrA8hiftNObSlFdTUuxHla4IhyNTW7GnZg5XAgmA51i7wkDPe8z6/8Cv7LbGZZJieGGlcXYN67ykJEL+hZTmQfiQ5G2DZIY66E1E2wT4shBOIP4Z99WFL8bV7jnCDV4yrQGaNhVm1DqWmVSn1k/uv6siEf/ghLb/Bn2PxbRY5ySlPjyEfWQ7iTnwR6hL3J6T0SWpMG/fZLEPuy3/hXhVIgzAKPNHuVVxrbSOYzwlhn0tlyTFk2dtCDrRjts8JWmdxijzAs3hp8mw14HLkpuJ9MPyAXG5SUDz7IZyPqcV//5KGDDM+gElDGZouDSJBnqH5KJlPLZNEMOHHVhM5Nn+MedfGdocR1O1PMBnTbanBNS7Zd8LzQxVXbm9mWobGFnibFixU9f1b5BSh7RzCIk9U5V4Vf52escf+PtpWW+8EXKPMBdjHgGsA8Qito+JcvnYa202aIrhjKdrmxv/gvlEDpQaCvsEFAjCsGczSklDGh0fmaEkr6kmCraa6vynyIKwoCs2e8IOwsHqsafayU6+AbvbDwDRcRigX9wGztY1A3/
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:AM6P189MB3107.EURP189.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(12006099003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022115727099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0di6vZZO4aPZvk7MF7Ayp85CInZQ8kMQWJmo12KkN+6LerE8u8Ioa7lzYdAe?=
 =?us-ascii?Q?VMjHw/ULCpPyn4FDOYReu2wx+23v9F/pkDI7KaQ70e+EPLNBYtipUdMnXUTT?=
 =?us-ascii?Q?kB0VYHXhHW/MLheP9Me1VG+KrR0FXo9Kvz0vmIG521LNIIYglX72p58Km0IL?=
 =?us-ascii?Q?B/4y2icIBSL1IcLjnuLyRJLJJoNHBpJGsVCrh3qOzyv7WMq7SMUfIzj2Yzbz?=
 =?us-ascii?Q?k1jDVTQ5dmDG0LdRGay5LWMEaxkwJ5kuRHQfZJAvIlE6iX6lkZcR0r0Qd9A1?=
 =?us-ascii?Q?5dFtVflQPXMKLcCIaqpjnKEgJf7gXXcLm9kYwZ8LzO+4ocdq3wBXS+6gSKPV?=
 =?us-ascii?Q?Iltyv9i7TBw1JaRYpNJdVfjx9pp+Ucqi0PCRYavKo8g36jE5ybDbuReYoJAx?=
 =?us-ascii?Q?trSMLB5P/zsXr25JyjibcXVfViN2LRI7F5Xb3V0RBG7eq/u/BlX3g4OnCW26?=
 =?us-ascii?Q?VudgP7L8GVGKuWVhclUe95re2qixjhkhVoaTQc6hsKoyEQaBcwzybqTH2Mtj?=
 =?us-ascii?Q?1bbcpgg1+/9xYabHY9Ot+zQ5cK0SanggE9oi+36A2qnauQ28wbZxSv1bMzjd?=
 =?us-ascii?Q?qwt9w3QYPLNtxPnHMuODqxLGeX/gYegTKEFvNGYsuQ4I/svvDwpgnjNxpLxb?=
 =?us-ascii?Q?whQ+2T1E1OpP5unEqVDT6wNlGD9eKn2HLs7UsbMjs4lpooBUXkulsWNSQ7im?=
 =?us-ascii?Q?D11Mo8SJv/SDGtC19PqVOPVYcRCs8JEd1/NlcdA0ElCZn+fx0uuWh9NYshUd?=
 =?us-ascii?Q?Uq3dztFkyIJ2Dqh4ko5QBFc+7/PoB12IAsAxRoTha2zHNF6P7ClOy/qz+x1f?=
 =?us-ascii?Q?KrMOrqv3lC3IOblnw6o5RP6hAZEGK8MXg0C0+u8PjwmaVPHXdtNwRoGtphP5?=
 =?us-ascii?Q?oH984qaWeVgA9djEKuM0ccEmSt46MLM/WqReL1zi/GmyXumYEh/RAOzDm1P/?=
 =?us-ascii?Q?pcxlynpOm2erE6XlkXsnNnE+5kdZkRbNdVD47+59cn+MGflfWUyCXDrsB7GT?=
 =?us-ascii?Q?4jba8slqyo8AqEFNNR1s3SF9QoAhyEbklRma9OWVJ3OmKhzNJEnaK6U81hZE?=
 =?us-ascii?Q?atGeFxARf0owMKQ1HsX4O7Sbad0sulfFHvsqjPHTk4EVj8yIWJFbL/XywJgj?=
 =?us-ascii?Q?zC2L+kzXCGDLQUN+/2RIRokQKjYnW3tEruAoJ6Bp5Ip8ejnv99Tg4deFN8un?=
 =?us-ascii?Q?rHLwGOBckYKgRtt0QSS9H72qyP1EpV6iWM3bn1/X90RW+sYVxBBz26+6bYpF?=
 =?us-ascii?Q?SzCbxvDJqI7Iz6h4eHXwHfhyqkZDrR7oQ/XFj9dlHKN+hA7JZd3tUXKRQs5c?=
 =?us-ascii?Q?w0LJzTMgzULZ1msePXHrSca7FL4llu2UCXOUowNzpz2ivlyA3C2vyzdSeZ2s?=
 =?us-ascii?Q?5ns4Zkdm6qi/pHCXkTp5glPR9nwP4N88GM9cgmsEbppahe91PCnIGApH06Cn?=
 =?us-ascii?Q?pZgT6z24MaYpDkCC0idtv4CLn2I/XwwIDFf0D+x1TYJR8b2VsilHC+d+G0wi?=
 =?us-ascii?Q?CMeDoCw+KEQ6Bxw7P3zfKlkeVzM2JMCe1QCxRbuMpU7D6+nsf7NzsgmK0jol?=
 =?us-ascii?Q?r5YUbiCj9wdXHaMtzsNidOKYux2rTGO24AkG9Y1bIvfGGITYoKe0201E5xRJ?=
 =?us-ascii?Q?9KZhlElPAvYXiglGt+x6plH/okfW04/Fj29pQlXsOBXqqlAyok3N6ZqbXaHQ?=
 =?us-ascii?Q?+2nI2+YJRMZMQxeQD1MZcY0mRxxFzK2cD4cZXLQDlXtMKq6VJvXe/wElGMR1?=
 =?us-ascii?Q?1yitIkUM0Q=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: cf609b34-6435-4dbe-cd1d-08df520aa929
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 13:29:45.2662
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: P510NxD0K6vsFKuo02D3BPsucqW+dg62iCcWhxX07oVHMKyo16TW4GsUzQJ3IlD0tGkAl7d2bmUYcuwZyTpl+lMr06QjKlbR6O5TSePSRA0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB2529
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:29:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251981
Content-Type: text/plain; charset="utf-8"

This patch was added to get more logs while debugging Yocto bug 15178.
That bug was fixed after sudo was removed from the ptest dependencies
[1], and run-ptest already prints the failure logs since [2], as
upstream suggested. So there is no need to keep this patch.

Tested with core-image-ptest-openssh on qemux86-64 (glibc and musl).

[1] https://git.openembedded.org/openembedded-core/commit/?id=3D47e754f483b=
674b207bfddcc8d4c5d9a3008e102
[2] https://git.openembedded.org/openembedded-core/commit/?id=3D5f817f5a389=
7bca39eb832bb910b032632f275b8

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...h-log-input-and-output-files-on-erro.patch | 59 -------------------
 .../openssh/openssh_10.6p2.bb                 |  1 -
 2 files changed, 60 deletions(-)
 delete mode 100644 meta/recipes-connectivity/openssh/openssh/0001-regress-=
banner.sh-log-input-and-output-files-on-erro.patch

diff --git a/meta/recipes-connectivity/openssh/openssh/0001-regress-banner.=
sh-log-input-and-output-files-on-erro.patch b/meta/recipes-connectivity/ope=
nssh/openssh/0001-regress-banner.sh-log-input-and-output-files-on-erro.patc=
h
deleted file mode 100644
index 46bd7e8d3cb..00000000000
--- a/meta/recipes-connectivity/openssh/openssh/0001-regress-banner.sh-log-=
input-and-output-files-on-erro.patch
+++ /dev/null
@@ -1,59 +0,0 @@
-From 715dcbdc4724618a4224a4ee78bdf9bef0cd26f4 Mon Sep 17 00:00:00 2001
-From: Mikko Rapeli <mikko.rapeli@linaro.org>
-Date: Mon, 11 Sep 2023 09:55:21 +0100
-Subject: [PATCH] regress/banner.sh: log input and output files on error
-
-Some test environments like yocto with qemu are seeing these
-tests failing. There may be additional error messages in the
-stderr of ssh cloent command. busybox cmp shows this error when
-first input file has less new line characters then second
-input file:
-
-cmp: EOF on /usr/lib/openssh/ptest/regress/banner.in
-
-Logging the full banner.out will show what other error messages
-are captured in addition of the expected banner.
-
-Full log of a failing banner test runs is:
-
-run test banner.sh ...
-test banner: missing banner file
-test banner: size 0
-cmp: EOF on /usr/lib/openssh/ptest/regress/banner.in
-banner size 0 mismatch
-test banner: size 10
-test banner: size 100
-cmp: EOF on /usr/lib/openssh/ptest/regress/banner.in
-banner size 100 mismatch
-test banner: size 1000
-test banner: size 10000
-test banner: size 100000
-test banner: suppress banner (-q)
-FAIL:  banner
-return value: 1
-
-See: https://bugzilla.yoctoproject.org/show_bug.cgi?id=3D15178
-
-Upstream-Status: Denied [https://github.com/openssh/openssh-portable/pull/=
437]
-
-Signed-off-by: Mikko Rapeli <mikko.rapeli@linaro.org>
-Signed-off-by: Jose Quaresma <jose.quaresma@foundries.io>
----
- regress/banner.sh | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/regress/banner.sh b/regress/banner.sh
-index a84feb5..de84957 100644
---- a/regress/banner.sh
-+++ b/regress/banner.sh
-@@ -32,7 +32,9 @@ for s in 0 10 100 1000 10000 100000 ; do
- 	verbose "test $tid: size $s"
- 	( ${SSH} -F $OBJ/ssh_proxy otherhost true 2>$OBJ/banner.out && \
- 		cmp $OBJ/banner.in $OBJ/banner.out ) || \
--		fail "banner size $s mismatch"
-+		( verbose "Contents of $OBJ/banner.in:"; cat $OBJ/banner.in; \
-+		  verbose "Contents of $OBJ/banner.out:"; cat $OBJ/banner.out; \
-+		  fail "banner size $s mismatch" )
- done
-=20
- trace "test suppress banner (-q)"
diff --git a/meta/recipes-connectivity/openssh/openssh_10.6p2.bb b/meta/rec=
ipes-connectivity/openssh/openssh_10.6p2.bb
index 24a91029492..99b1a5a7c2a 100644
--- a/meta/recipes-connectivity/openssh/openssh_10.6p2.bb
+++ b/meta/recipes-connectivity/openssh/openssh_10.6p2.bb
@@ -23,7 +23,6 @@ SRC_URI =3D "https://ftp.openbsd.org/pub/OpenBSD/OpenSSH/=
portable/openssh-${PV}.ta
            file://volatiles.99_sshd \
            file://run-ptest \
            file://sshd_check_keys \
-           file://0001-regress-banner.sh-log-input-and-output-files-on-err=
o.patch \
            "
 SRC_URI[sha256sum] =3D "9ae44872090cf2f06b3cf9ff147e7f16f309671340763ed2f9=
9248398ae29d5b"
=20
