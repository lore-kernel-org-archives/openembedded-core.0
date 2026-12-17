Received: from PA4PR04CU001.outbound.protection.outlook.com (PA4PR04CU001.outbound.protection.outlook.com [40.107.162.18])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.20383.1797513252207072862
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 05:14:12 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=Iv0pqvvL;
 spf=pass (domain: est.tech, ip: 40.107.162.18, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xbvwPD611XLAt8CY1yJE5mm9TgIORlkFc7fNjOm7REL6tj7xOuIvOqSAcXwUAktJJPRe5Cld5XP7WwXhM7NwdvytQnJiq3PO8cbnsY1+4QtHaviz+BZLf5u/PJepW8n89h8av0ABqD2ntHQSIQ+6iQrI/71bMzxcCVgNdeO7GAvptVRqwSNMj9/GiMXYMgQjdHTGs3VZjNny7kf+QJYxdE5tlXoMAd1dyCEic3RpbVobUi3xvIuEwuy5sDCac7lMEJqUIzfY0IzTGZF9Pnv924QAnyezM1X7yhh9CM4QpeM2o/93hPmKr9HkTn4PF0dkhYK8OYHg/aZ7T+LEDtisdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HMnAjbe/X7Ey8iVkV4+wET382uv3NubtpuFAWOrrOBY=;
 b=SXWOBUgRQ5tuZJxvjCPdzSZ4YGgTCvE5jY3Y/rxs2Z09wOerH084iaVQfP2Udp6aMtZWeAyg2MxNiaBRTTPgTmVKJjaUPpbJPKxLWDbdZmDQ1LylfDbLsZQNRR5BYNBC/OEgfUxhdzjHOL/yZEBM1IAU8THR8VtAajR1tIGMut4/wblLTmHJgoxDUYhemqUUeI0qyqfZBEldSVUZpXC9K2HRlMiCE2yVEr0r5QDD7GIh35g0JKbZS2yFxM3jIlX/WQSp+b36mzWpu1kbjQQ9L88mei/BCyCGTbXdCCWFt7shLippEvqRrrfcKP96mRmozxBxA6nkO9tAQqkk8KamAg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HMnAjbe/X7Ey8iVkV4+wET382uv3NubtpuFAWOrrOBY=;
 b=Iv0pqvvLavneQZY8r9xMqzFAxqyCeQqR/ZKNoaw9/NgFyxE9MYWIN6aUazVPWRXYtc+UsMCAZGMspm5beFvXnwIyd8Fzz4yvNaC8ovkLx0O9fRYG6K5ZGD60T0ft/TyBI3IFj/C1pq2OrSE8Pu7vdt4CRCWK133Hm+g5OuVAPDUTuLSGV2ZEXkotCAFXQvPj2z4rc2ZCXSkGrJJIQ8eJUiVi6i1EY5I77ht5FPEmknIHsAaIQooDDP53kDlklac299TGs1+brVvYfwppvbb6itl7orRNknLWF+G8PdlePg2EhF4hjuUhjRHlWmVQgvHcR0p+G5PF1WsyrxryGdg54A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DB9P189MB3527.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 17 Dec 2026
 13:14:06 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 13:14:06 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Khem Raj <raj.khem@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH v2 2/2] glibc: drop GLIBC.cross-building
Date: Thu, 17 Dec 2026 14:13:44 +0100
Message-ID: <20261217131344.37611-2-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261217131344.37611-1-jaipaul.cheernam@est.tech>
References: <20261217131344.37611-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0622.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:294::7) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DB9P189MB3527:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8a9fdaa2-b27d-4b2c-a510-656f5f40ac6e
request-id: ea2d4813-3170-4e3e-0a25-08df5c3fa120
X-MS-Office365-Filtering-Correlation-Id: ea2d4813-3170-4e3e-0a25-08df5c3fa120
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|23010399003|366016|18002099003|22082099003|261022105027099003|10067099003|261021121427099003|261022075727099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261028144727099003|6133799003|56012099006|5023799004|11063799006|261009221227099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info: ioTHyuHefEbYevnEOGEt7TmCEUEUQwIF670qPdvp3MTDJ32CzokizZYNy1vy5EX0HwTUaDfwB7oxo6vhfDW+lCcQ+Nyt8YqaTqa06Y8Bk52gMDK1L5nUlv9/0SklcQggkPDMXvmevQTbP91YoQs1MBaEEkuYjp0c4eURpEZ37S0b8PdN8SmYlSJo0syCdiTjPPVCr1KYA63v87F1R7piRCJv6amaRP2gWJR9bZguf8xz9fdyCTWP61pWU+k9d+V6zNu5M/40xBAxLifX35I8YhJvHmJ0YfniPiZPDXaDf6sYhYF2mas076cV396WVtQGn0ehFpAfXD7ifj2cgGW1r7elVd8wqlb8NbRYmYDFK4xVjBVYIIjYUnZv5ZIbtxn8AV8D4eS2ksS7hsR2xHr1+jJpShKeXFmwzUX1SevxiM9f3R+GfnK7ekNnpFFzJKLgx/bhdVN8kk9jq8Z7V/rEC7CQtToaT2hBtjLpbq3EMKB0+fWKRlEV/GWI5oesE4AxgBGs8DU3yv0nMSvLkkothOe+SUcr0AefvZ8TSmf2181hiahhqlQjugGD8Nb+Oh4skn3MGpkmp8vJ3APEJD2xNA2ViCxEmDSmEI1SZARC+Zu3xybJD/tO+n3Rouu2IWXl
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(18002099003)(22082099003)(261022105027099003)(10067099003)(261021121427099003)(261022075727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261028144727099003)(6133799003)(56012099006)(5023799004)(11063799006)(261009221227099003)(261009223027099003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Tgfu0JEUZBTkALC5DQrorTlsJVc9Ekbtwd6ZIkMwKIb4BezXfpVHwtTZcy7R?=
 =?us-ascii?Q?jxmV3BVqOJvc7ELpJs0M8U6ugvXRBYrZ7sqpz7LAjd1k+KuPWddkQ2m2uvFT?=
 =?us-ascii?Q?MlRcvMDCHjigfyQp0NhCJVMI5revUnqT/L4tGApKfL7qGRgxCbBN58K0AUYh?=
 =?us-ascii?Q?wM71GpSiyobn0nuJlDWXXUcNRcoJKnUiJLOCV/PMDhETwma2uXoAaYYRPM3G?=
 =?us-ascii?Q?5hn+kvDHPIFn4L0B580ovN/uvxE6vsetAUZpJxlDYGIjIs23JhWP9tByp+tA?=
 =?us-ascii?Q?UFHEN2NzRtcWMU5ahQjUCkft/Qpzdrba7r80kp8sG1yrRW8urOp5UvQw37nL?=
 =?us-ascii?Q?Eo/kfgZ5l84ihpbiVd2JSsNzkfkywrovGC4HW+0027ivjltMzkSodPO5E45z?=
 =?us-ascii?Q?mG0uvXE0Gxq0VHVlY8HDxIfpZ9Z0YI8uVlrgAHbm6Z+crukiHur/8AYnr/NL?=
 =?us-ascii?Q?3ihnToAP6e8ilCf9Gj713BYSf1LAZORFKHZrf948grPeZlQGoutc8tJ4KOs+?=
 =?us-ascii?Q?EeKl49gQy2qhYiHtTbadprJ2NC80hqYHSpiwFQ3x/enu9ZC7glhmJsa3j4ak?=
 =?us-ascii?Q?y8c/abMvHGzyanhiEZ3U+B1pdCNspOdmW6op/3abMPouHAAcm1ypbsl9SwWR?=
 =?us-ascii?Q?GHgkgd8f9Cuqx6vXn6jMGP0ZcOJvsPotzk80cBCp9YCsqojxsJFsueFxXwBf?=
 =?us-ascii?Q?30Qbs5CsM9Q58G3tFtGQ07uhOwPo41d6GxnMD4WwTm8mhtNMOPikK1lIr9TT?=
 =?us-ascii?Q?+mCA9BLXESywCd6nZUJltb9a439aFs+wg7qpQy5dhTJPzGjZQbtrumiHKOmb?=
 =?us-ascii?Q?w3wmJEWgbWNm4FCddE/ZVGvaDAGXOAOSc34C74C1c2JXO4BRlGdEBWmDMMYS?=
 =?us-ascii?Q?ASX3bCDBQHUU3Xz6RRtgcVeZGj2cin0c+xTekcOfVSoXSYNMkPaOYLu9gD+6?=
 =?us-ascii?Q?yobaFXUX3+vtKjKJ5of7Nx0SOVzfI2uSCJ2BZ836U26x0Gh4DCweiyaayeGU?=
 =?us-ascii?Q?ai+lTxysEtN6gE+dBljVyhQk07rO1Nna1+WbnD/q5BrXtDtxqQdT5jn+Ruqr?=
 =?us-ascii?Q?frXGjJu3HsEGcyZ4f7zLPCUarkNQ5BFa9kbfPDEd4dOFNu9WXDUHTFJ9ncS7?=
 =?us-ascii?Q?1DdVOi3x61xkxygsHTmaFE+4qJjXjDCcMLX5hkAHqoaLZAQP6+O8V0zHOG5H?=
 =?us-ascii?Q?nSzIyQQgYGbrsZ5gZjdrBe7x3G4dAZheShqfvpMbZlxefVkakpQ8rrcjIu5i?=
 =?us-ascii?Q?vqaGC+z2QQ20kA5EBe+BhF7HYXhtdifWd97AqHLFIG9lwdT1YwD5j7SmXBIG?=
 =?us-ascii?Q?I9Ihqs0Lr+lpZWnVIEqquvzEZh1vlvjE4s9THKJJ+hNoQm2q2n6+ohB11Ur7?=
 =?us-ascii?Q?RyS9LLrqPWPjn4JbV5hpuB1DIZWEUmEhS0hAVDaSDb+B87t4yPG9UMlSWDyz?=
 =?us-ascii?Q?9ZYAlNM4kfGzPGdtwlMy0o3qC3Q4vWoneghQ/u/Skrqgto3aGs1VkjVsthzN?=
 =?us-ascii?Q?ipmTKSqWtySri/YF68EERjF+mZOHUzaEuYapbmV0Bnvsl2ud8Ow3u89ufAxh?=
 =?us-ascii?Q?OUKcqNaGT5Cc4GZCq9FqqD9VJ72uIGh4YAiBEo74tDjonajWoH9ciTIQo0Oz?=
 =?us-ascii?Q?o3y6F+hECDTP1rQg+xmWgRJiVjnwCnSMwNiOy6WFO1ixOQG+WRDNNTXFeqLn?=
 =?us-ascii?Q?iqXDeT/LEZblo2iwmbAqj3eJ2IPASOeCVumbB72dgEW6k1XgZVCJ1N4Mv3R7?=
 =?us-ascii?Q?tjdnKPPrqA=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ea2d4813-3170-4e3e-0a25-08df5c3fa120
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 13:14:06.8122
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K7TbqHZSQO3TPx8dYOcRghFwTtQ5nxqOHBDgNWYDk4Y18740n6r07d50GMWZXQv2lsXQGid8d4xdmx9yyZwwOBL3JfwUtMdfk2nHArud7ho=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9P189MB3527
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:14:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253196
Content-Type: text/plain; charset="utf-8"

The bootstrap it describes no longer applies since
0010-eglibc-Help-bootstrap-cross-toolchain.patch was dropped.

Suggested-by: Khem Raj <raj.khem@gmail.com>
Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 .../glibc/glibc/GLIBC.cross-building          | 383 ------------------
 meta/recipes-core/glibc/glibc_2.44.bb         |   1 -
 2 files changed, 384 deletions(-)
 delete mode 100644 meta/recipes-core/glibc/glibc/GLIBC.cross-building

diff --git a/meta/recipes-core/glibc/glibc/GLIBC.cross-building b/meta/reci=
pes-core/glibc/glibc/GLIBC.cross-building
deleted file mode 100644
index e6e0da1aaf0..00000000000
--- a/meta/recipes-core/glibc/glibc/GLIBC.cross-building
+++ /dev/null
@@ -1,383 +0,0 @@
-                                                        -*- mode: text -*-
-
-                        Cross-Compiling GLIBC
-                  Jim Blandy <jimb@codesourcery.com>
-
-
-Introduction
-
-Most GNU tools have a simple build procedure: you run their
-'configure' script, and then you run 'make'.  Unfortunately, the
-process of cross-compiling the GNU C library is quite a bit more
-involved:
-
-1) Build a cross-compiler, with certain facilities disabled.
-
-2) Configure the C library using the compiler you built in step 1).
-   Build a few of the C run-time object files, but not the rest of the
-   library.  Install the library's header files and the run-time
-   object files, and create a dummy libc.so.
-
-3) Build a second cross-compiler, using the header files and object
-   files you installed in step 2.
-
-4) Configure, build, and install a fresh C library, using the compiler
-   built in step 3.
-
-5) Build a third cross-compiler, based on the C library built in step 4.
-
-The reason for this complexity is that, although GCC and the GNU C
-library are distributed separately, they are not actually independent
-of each other: GCC requires the C library's headers and some object
-files to compile its own libraries, while the C library depends on
-GCC's libraries.  GLIBC includes features and bug fixes to the stock
-GNU C library that simplify this process, but the fundamental
-interdependency stands.
-
-In this document, we explain how to cross-compile an GLIBC/GCC pair
-from source.  Our intended audience is developers who are already
-familiar with the GNU toolchain and comfortable working with
-cross-development tools.  While we do present a worked example to
-accompany the explanation, for clarity's sake we do not cover many of
-the options available to cross-toolchain users.
-
-
-Preparation
-
-GLIBC requires recent versions of the GNU binutils, GCC, and the
-Linux kernel.  The web page <http://www.eglibc.org/prerequisites>
-documents the current requirements, and lists patches needed for
-certain target architectures.  As of this writing, these build
-instructions have been tested with binutils 2.22.51, GCC 4.6.2,
-and Linux 3.1.
-
-First, let's set some variables, to simplify later commands.  We'll
-build GLIBC and GCC for an ARM target, known to the Linux kernel
-as 'arm', and we'll do the build on an Intel x86_64 Linux box:
-
-    $ build=3Dx86_64-pc-linux-gnu
-    $ host=3D$build
-    $ target=3Darm-none-linux-gnueabi
-    $ linux_arch=3Darm
-
-We're using the aforementioned versions of Binutils, GCC, and Linux:
-
-    $ binutilsv=3Dbinutils-2.22.51
-    $ gccv=3Dgcc-4.6.2
-    $ linuxv=3Dlinux-3.1
-
-We're carrying out the entire process under '~/cross-build', which
-contains unpacked source trees for binutils, gcc, and linux kernel,
-along with GLIBC svn trunk (which can be checked-out with
-'svn co http://www.eglibc.org/svn/trunk eglibc'):
-
-    $ top=3D$HOME/cross-build/$target
-    $ src=3D$HOME/cross-build/src
-    $ ls $src
-    binutils-2.22.51  glibc  gcc-4.6.2  linux-3.1
-
-We're going to place our build directories in a subdirectory 'obj',
-we'll install the cross-development toolchain in 'tools', and we'll
-place our sysroot (containing files to be installed on the target
-system) in 'sysroot':
-
-    $ obj=3D$top/obj
-    $ tools=3D$top/tools
-    $ sysroot=3D$top/sysroot
-
-
-Binutils
-
-Configuring and building binutils for the target is straightforward:
-
-    $ mkdir -p $obj/binutils
-    $ cd $obj/binutils
-    $ $src/$binutilsv/configure \
-    >     --target=3D$target \
-    >     --prefix=3D$tools \
-    >     --with-sysroot=3D$sysroot
-    $ make
-    $ make install
-
-
-The First GCC
-
-For our work, we need a cross-compiler targeting an ARM Linux
-system.  However, that configuration includes the shared library
-'libgcc_s.so', which is compiled against the GLIBC headers (which we
-haven't installed yet) and linked against 'libc.so' (which we haven't
-built yet).
-
-Fortunately, there are configuration options for GCC which tell it not
-to build 'libgcc_s.so'.  The '--without-headers' option is supposed to
-take care of this, but its implementation is incomplete, so you must
-also configure with the '--with-newlib' option.  While '--with-newlib'
-appears to mean "Use the Newlib C library", its effect is to tell the
-GCC build machinery, "Don't assume there is a C library available."
-
-We also need to disable some of the libraries that would normally be
-built along with GCC, and specify that only the compiler for the C
-language is needed.
-
-So, we create a build directory, configure, make, and install.
-
-    $ mkdir -p $obj/gcc1
-    $ cd $obj/gcc1
-    $ $src/$gccv/configure \
-    >     --target=3D$target \
-    >     --prefix=3D$tools \
-    >     --without-headers --with-newlib \
-    >     --disable-shared --disable-threads --disable-libssp \
-    >     --disable-libgomp --disable-libmudflap --disable-libquadmath \
-    >     --disable-decimal-float --disable-libffi \
-    >     --enable-languages=3Dc
-    $ PATH=3D$tools/bin:$PATH make
-    $ PATH=3D$tools/bin:$PATH make install
-
-
-Linux Kernel Headers
-
-To configure GLIBC, we also need Linux kernel headers in place.
-Fortunately, the Linux makefiles have a target that installs them for
-us.  Since the process does modify the source tree a bit, we make a
-copy first:
-
-    $ cp -r $src/$linuxv $obj/linux
-    $ cd $obj/linux
-
-Now we're ready to install the headers into the sysroot:
-
-    $ PATH=3D$tools/bin:$PATH \
-    > make headers_install \
-    >      ARCH=3D$linux_arch CROSS_COMPILE=3D$target- \
-    >      INSTALL_HDR_PATH=3D$sysroot/usr
-
-
-GLIBC Headers and Preliminary Objects
-
-Using the cross-compiler we've just built, we can now configure GLIBC
-well enough to install the headers and build the object files that the
-full cross-compiler will need:
-
-    $ mkdir -p $obj/glibc-headers
-    $ cd $obj/glibc-headers
-    $ BUILD_CC=3Dgcc \
-    > CC=3D$tools/bin/$target-gcc \
-    > CXX=3D$tools/bin/$target-g++ \
-    > AR=3D$tools/bin/$target-ar \
-    > RANLIB=3D$tools/bin/$target-ranlib \
-    > $src/glibc/libc/configure \
-    >     --prefix=3D/usr \
-    >     --with-headers=3D$sysroot/usr/include \
-    >     --build=3D$build \
-    >     --host=3D$target \
-    >     --disable-profile --without-gd --without-cvs \
-    >     --enable-add-ons=3Dnptl,libidn,../ports
-
-The option '--prefix=3D/usr' may look strange, but you should never
-configure GLIBC with a prefix other than '/usr': in various places,
-GLIBC's build system checks whether the prefix is '/usr', and does
-special handling only if that is the case.  Unless you use this
-prefix, you will get a sysroot that does not use the standard Linux
-directory layouts and cannot be used as a basis for the root
-filesystem on your target system compatibly with normal GLIBC
-installations.
-
-The '--with-headers' option tells GLIBC where the Linux headers have
-been installed.
-
-The '--enable-add-ons=3Dnptl,libidn,../ports' option tells GLIBC to look
-for the listed glibc add-ons. Most notably the ports add-on (located
-just above the libc sources in the GLIBC svn tree) is required to
-support ARM targets.
-
-We can now use the 'install-headers' makefile target to install the
-headers:
-
-    $ make install-headers install_root=3D$sysroot \
-    >                      install-bootstrap-headers=3Dyes
-
-The 'install_root' variable indicates where the files should actually
-be installed; its value is treated as the parent of the '--prefix'
-directory we passed to the configure script, so the headers will go in
-'$sysroot/usr/include'.  The 'install-bootstrap-headers' variable
-requests special handling for certain tricky header files.
-
-Next, there are a few object files needed to link shared libraries,
-which we build and install by hand:
-
-    $ mkdir -p $sysroot/usr/lib
-    $ make csu/subdir_lib
-    $ cp csu/crt1.o csu/crti.o csu/crtn.o $sysroot/usr/lib
-
-Finally, 'libgcc_s.so' requires a 'libc.so' to link against.  However,
-since we will never actually execute its code, it doesn't matter what
-it contains.  So, treating '/dev/null' as a C source file, we produce
-a dummy 'libc.so' in one step:
-
-    $ $tools/bin/$target-gcc -nostdlib -nostartfiles -shared -x c /dev/nul=
l \
-    >                        -o $sysroot/usr/lib/libc.so
-
-
-The Second GCC
-
-With the GLIBC headers and selected object files installed, we can
-now build a GCC that is capable of compiling GLIBC.  We configure,
-build, and install the second GCC, again building only the C compiler,
-and avoiding libraries we won't use:
-
-    $ mkdir -p $obj/gcc2
-    $ cd $obj/gcc2
-    $ $src/$gccv/configure \
-    >     --target=3D$target \
-    >     --prefix=3D$tools \
-    >     --with-sysroot=3D$sysroot \
-    >     --disable-libssp --disable-libgomp --disable-libmudflap \
-    >     --disable-libffi --disable-libquadmath \
-    >     --enable-languages=3Dc
-    $ PATH=3D$tools/bin:$PATH make
-    $ PATH=3D$tools/bin:$PATH make install
-
-
-GLIBC, Complete
-
-With the second compiler built and installed, we're now ready for the
-full GLIBC build:
-
-    $ mkdir -p $obj/glibc
-    $ cd $obj/glibc
-    $ BUILD_CC=3Dgcc \
-    > CC=3D$tools/bin/$target-gcc \
-    > CXX=3D$tools/bin/$target-g++ \
-    > AR=3D$tools/bin/$target-ar \
-    > RANLIB=3D$tools/bin/$target-ranlib \
-    > $src/glibc/libc/configure \
-    >     --prefix=3D/usr \
-    >     --with-headers=3D$sysroot/usr/include \
-    >     --with-kconfig=3D$obj/linux/scripts/kconfig \
-    >     --build=3D$build \
-    >     --host=3D$target \
-    >     --disable-profile --without-gd --without-cvs \
-    >     --enable-add-ons=3Dnptl,libidn,../ports
-
-Note the additional '--with-kconfig' option. This tells GLIBC where to
-find the host config tools used by the kernel 'make config' and 'make
-menuconfig'.  These tools can be re-used by GLIBC for its own 'make
-*config' support, which will create 'option-groups.config' for you.
-But first make sure those tools have been built by running some
-dummy 'make *config' calls in the kernel directory:
-
-    $ cd $obj/linux
-    $ PATH=3D$tools/bin:$PATH make config \
-    >      ARCH=3D$linux_arch CROSS_COMPILE=3D$target- \
-    $ PATH=3D$tools/bin:$PATH make menuconfig \
-    >      ARCH=3D$linux_arch CROSS_COMPILE=3D$target- \
-
-Now we can configure and build the full GLIBC:
-
-    $ cd $obj/glibc
-    $ PATH=3D$tools/bin:$PATH make defconfig
-    $ PATH=3D$tools/bin:$PATH make menuconfig
-    $ PATH=3D$tools/bin:$PATH make
-    $ PATH=3D$tools/bin:$PATH make install install_root=3D$sysroot
-
-At this point, we have a complete GLIBC installation in '$sysroot',
-with header files, library files, and most of the C runtime startup
-files in place.
-
-
-The Third GCC
-
-Finally, we recompile GCC against this full installation, enabling
-whatever languages and libraries we would like to use:
-
-    $ mkdir -p $obj/gcc3
-    $ cd $obj/gcc3
-    $ $src/$gccv/configure \
-    >     --target=3D$target \
-    >     --prefix=3D$tools \
-    >     --with-sysroot=3D$sysroot \
-    >     --enable-__cxa_atexit \
-    >     --disable-libssp --disable-libgomp --disable-libmudflap \
-    >     --enable-languages=3Dc,c++
-    $ PATH=3D$tools/bin:$PATH make
-    $ PATH=3D$tools/bin:$PATH make install
-
-The '--enable-__cxa_atexit' option tells GCC what sort of C++
-destructor support to expect from the C library; it's required with
-GLIBC.
-
-And since GCC's installation process isn't designed to help construct
-sysroot trees, we must manually copy certain libraries into place in
-the sysroot.
-
-    $ cp -d $tools/$target/lib/libgcc_s.so* $sysroot/lib
-    $ cp -d $tools/$target/lib/libstdc++.so* $sysroot/usr/lib
-
-
-Trying Things Out
-
-At this point, '$tools' contains a cross toolchain ready to use
-the GLIBC installation in '$sysroot':
-
-    $ cat > hello.c <<EOF
-    > #include <stdio.h>
-    > int
-    > main (int argc, char **argv)
-    > {
-    >   puts ("Hello, world!");
-    >   return 0;
-    > }
-    > EOF
-    $ $tools/bin/$target-gcc -Wall hello.c -o hello
-    $ cat > c++-hello.cc <<EOF
-    > #include <iostream>
-    > int
-    > main (int argc, char **argv)
-    > {
-    >   std::cout << "Hello, C++ world!" << std::endl;
-    >   return 0;
-    > }
-    > EOF
-    $ $tools/bin/$target-g++ -Wall c++-hello.cc -o c++-hello
-
-
-We can use 'readelf' to verify that these are indeed executables for
-our target, using our dynamic linker:
-
-    $ $tools/bin/$target-readelf -hl hello
-    ELF Header:
-    ...
-      Type:                              EXEC (Executable file)
-      Machine:                           ARM
-
-    ...
-    Program Headers:
-      Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Al=
ign
-      PHDR           0x000034 0x10000034 0x10000034 0x00100 0x00100 R E 0x=
4
-      INTERP         0x000134 0x00008134 0x00008134 0x00013 0x00013 R   0x=
1
-          [Requesting program interpreter: /lib/ld-linux.so.3]
-      LOAD           0x000000 0x00008000 0x00008000 0x0042c 0x0042c R E 0x=
8000
-    ...
-
-Looking at the dynamic section of the installed 'libgcc_s.so', we see
-that the 'NEEDED' entry for the C library does include the '.6'
-suffix, indicating that was linked against our fully build GLIBC, and
-not our dummy 'libc.so':
-
-    $ $tools/bin/$target-readelf -d $sysroot/lib/libgcc_s.so.1
-    Dynamic section at offset 0x1083c contains 24 entries:
-      Tag        Type                         Name/Value
-     0x00000001 (NEEDED)                     Shared library: [libc.so.6]
-     0x0000000e (SONAME)                     Library soname: [libgcc_s.so.=
1]
-    ...
-
-
-And on the target machine, we can run our programs:
-
-    $ $sysroot/lib/ld.so.1 --library-path $sysroot/lib:$sysroot/usr/lib \
-    > ./hello
-    Hello, world!
-    $ $sysroot/lib/ld.so.1 --library-path $sysroot/lib:$sysroot/usr/lib \
-    > ./c++-hello
-    Hello, C++ world!
diff --git a/meta/recipes-core/glibc/glibc_2.44.bb b/meta/recipes-core/glib=
c/glibc_2.44.bb
index 44e46eafbde..461f31a1df6 100644
--- a/meta/recipes-core/glibc/glibc_2.44.bb
+++ b/meta/recipes-core/glibc/glibc_2.44.bb
@@ -44,7 +44,6 @@ SRC_URI =3D  "${GLIBC_GIT_URI};branch=3D${SRCBRANCH};name=
=3Dglibc \
            file://etc/ld.so.conf \
            file://generate-supported.mk \
            file://makedbs.sh \
-           file://GLIBC.cross-building;subdir=3D${BP} \
            file://GLIBC.cross-testing;subdir=3D${BP} \
            \
            ${NATIVESDKFIXES} \
