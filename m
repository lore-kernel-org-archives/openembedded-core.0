Received: from DB3PR0202CU003.outbound.protection.outlook.com (DB3PR0202CU003.outbound.protection.outlook.com [52.101.84.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.74276.1797252695650464768
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 04:51:36 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=VBD2DHDU;
 spf=pass (domain: est.tech, ip: 52.101.84.54, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qZMp++lXbBF3a+5EAEbDQ4246XWTH3KPk+idh3Ur8kyw5K1WqSojJVmud6wvbECsw98r7xeZUFOWKAaMEiwED0EbiVssWItLSStLghWT4dHEIVa5flrAuLn34d5kYL4y92fW79O6SX3to5ON5Nbzp+9cXt/hR24qSCSJq9h7cTuH2xsgjbaWyTkI5TEX6n3ioPoY3dEO9v64zQEhHcuyCcEg1GIbsDo2rhcOjmJAw0MpGhpEGhptezxBN6n2NkKamFPlGMn5LawBPo/zanv/EKEhLX3p6bdVDeD4BnJFW96sfz3xT0YNvzpa1F6EtXF+x0aXgrsis0/TNVRaBGi9yQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8R1uB0DoBd6XbPerjsSi+Sp1pxQsplwvVobKLmCMdM0=;
 b=ZWzI+FcIL57TeQGlASHwCaJk1rWSIhG1NPibwN1oys3s9DLFMpFxTe/RxaIpg96TFR1PdnYVUxCq8j7GFapJSACUhKdD6ixM3e1bNHD0xbkyyeqXWg8kAfwrCnZR9AKyqjX2o36zH6fWt+1llNn6vIPIWr7KY8EICKNlhXXn4aSpBaS46ov1mnoTY40lE/R94K324lcivaL6Kumx5z7cbYXO6V9cRsShVapa/DNL76YRUftY0iX5pnUcaNwEQhlodmWmgm1ME1A/lgD35QKX4jH75kc/3ptEXyAVTm0cBdqFUIMOG1snH31Pm7hYlOhVusaTpLKXNSx0kmwYIyJfuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8R1uB0DoBd6XbPerjsSi+Sp1pxQsplwvVobKLmCMdM0=;
 b=VBD2DHDUaDo3xrSN7unDeo1owYV1IyZNg+RBaDoRrR3+fX+LyUAkpVeJ8EwUWKecICeYguPPU8x6FW98Y/P8HXYVslzsGV74FAB8AdxT/XLI3oESse2Jm1eInAtiy4M70YplIv///ccyXkAbiCqUMwJ2n9bAtjvPhRz6xKlxI7Id16/XR7Crhc3/EMBhTMBtUsney4qlBBvt5vpoClFliVpWyBzdAYTkwcpZlabZKhashDSvfmHAgLrurM8mtHAfwR0heeqgeb5lL40Ex4pPOfk50G5+KGSHMg0OI1FILshCdW7hL21n73gIsGAtrWtfZ7fzCrjLMzZ5ikA+Ew3UuQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by DU0P189MB2201.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Mon, 14 Dec 2026
 12:50:54 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 12:50:48 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Jaipaul Cheernam <jaipaul.cheernam@est.tech>,
	Khem Raj <raj.khem@gmail.com>
Subject: [PATCH 16/29] glibc: drop 0009-eglibc-Cross-building-and-testing-instructions.patch
Date: Mon, 14 Dec 2026 13:49:06 +0100
Message-ID: <20261214124919.96271-17-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO0P265CA0014.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:355::16) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|DU0P189MB2201:EE_
X-MS-PublicTrafficType: Email
client-request-id: 06b6f4b3-81ef-410b-b4f4-edda41151267
request-id: 27490acf-3b79-49e6-6b8e-08df59e0c351
X-MS-Office365-Filtering-Correlation-Id: 27490acf-3b79-49e6-6b8e-08df59e0c351
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|18002099003|22082099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261026121527099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261102123227099003|261009220027099003|261009223327099003|261009221727099003|261009223027099003|261009221227099003|6133799003|56012099006|11063799006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: zCxpOk+mvWTRvGbOWlyFd2rW2dEfGdC/7yNJr3c/sa00mfEf3IVSWTnyxSe23jA8Sf0mf872fhzBwUYjbpz3hJnB7cFcVS3Txw/7o+zsxcJ6r8Ct3YlaAmZ8/LQyGrYMAhhCLlZktO/GsasAid2SSBGnDT9UUkW4Ih8Hz4U46CLCOrHkWGGKOWsffAkyAzjCVoEnK4laXIWbxxgrsIYgKbUUzYQ/Cf1MKZ0Yjv0Ag8hnm3VhPT2BpJvV+HniMcFf+a/vu46bLQApMqse3EB8gBNHaH78cKZ53YsH3dbeH3w7APZfU3emu+E3X55cZkfV9zIvT681CuHPimyHGfOv6HxzL0XYhuEMIa8uVXu9YaUl6HUzywZfIwByzsg5EweV5P6qV02PcTDIHQEu8Y18Oenb7+Cn6JbTNUgm2jaOoG6hiObif/xsigV1RUvozycpJRmar/vNsnGJ1x0GIsCXxUvrfuSByl80cV8n2OiGzoUmsJSV0YVoLnrjeBQ6h++db7Doi9nMFG8TcSSmUnAmiE7erZvP7NXKaeqyL0oHMdsigl19D+oi2gDQlXdT2sCbwgKdtxWNf/ij7XHDSu8TmNzG5Qo87pUoyYdAlk3yALQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026121527099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261009220027099003)(261009223327099003)(261009221727099003)(261009223027099003)(261009221227099003)(6133799003)(56012099006)(11063799006)(5023799004)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bfI8W7QQ8krXvn2bgrlHLagePpyg90kfwW1Wn0czSro1RFxJoTzgxke5NlZs?=
 =?us-ascii?Q?6or5uxTn2LeqN32E8E8Ub5VQosLIqomRl1uA+KqUPU8QLQL49axQeGKk5szh?=
 =?us-ascii?Q?lKmAOMx17G6mSFWwp9X+DZDDae/2ynmpzczpPXhaMhdlmfpUM4rRIxmmr3tu?=
 =?us-ascii?Q?l8k/HejL2ZoJpv2QKZfnplywZGOfkQsD8SeLHct1InPnGsLXxEB+OFz9Cof8?=
 =?us-ascii?Q?cPELjsuK15WroTIyFofw+Crgq1Mt85gALYRcsFoxn5tn2ZL+K1rok3LLZRiE?=
 =?us-ascii?Q?sSV0xJ/xUy4FrIBo9UDLVrMpMMspjvei05G25YWTekv7c1urGpedqBnZRG4A?=
 =?us-ascii?Q?mwu4YbQazvt2Dga4mjv4h1o39pmO9hD6gbSQX1eLgx7tXCKuQFw3qY/0/GI8?=
 =?us-ascii?Q?amuwJx65LztwEzB5dSu22uQVtoR3kQK8e2znnNg/+pX6PSWB+b/QGNNxHqFL?=
 =?us-ascii?Q?Bbtq5wQOMERnbO/Wq2X524UOe9VF6Fah0KNBky7/wKujx0XygMqOLmrVw5ud?=
 =?us-ascii?Q?bGWxmixiFe/CPzc+bWO38GJwt5SCn/L7viSPgOn/GUC/6XwMATFPqVzOsJPr?=
 =?us-ascii?Q?9nQe3QFqpd9ZTCsc+S3rRXO1eWGAVoL4FtKgh3gpP2DkY41JI/A5bn4xFaKJ?=
 =?us-ascii?Q?pBQoJWIp9ed7+JwGnB2fnp3YJzpcqTyELg8sxAczYksQ91DYCnmmcgUZZhJR?=
 =?us-ascii?Q?u0IiYX8FQReE+9nEJb3lU+sX5KJzuEaUZ6eArMVSxSsuxCGgyXwzC2bIZ1VB?=
 =?us-ascii?Q?R2UPJJF8lYoKC9+1LKQNMNLCZjIo1SNrCfbsyIJ++YA70md1192H3OkU4Gpm?=
 =?us-ascii?Q?R9G79VE3AYKZ1Fn6EjspObgfAVMAOaVwr0OVL1mt0ORI9atjGpd1xPVQX9bw?=
 =?us-ascii?Q?gM8/qJpkPZ2EkhsV0gFcBX+ziVZtCFbta/v3tPQT0MBA0zkkKxbmRWWdcRMM?=
 =?us-ascii?Q?3El++UqtW27K0CTCJQvsrw4U291g3z83IC6+u8FSi3UBRVtIZCbCKt9Yh0Vj?=
 =?us-ascii?Q?HJppUNA846s3EkXUNaffcbqrNI4ewaTHJSHsir4CeWPI8gS5DtQKrCKUkAy/?=
 =?us-ascii?Q?jYmJeofKaitS9iTFyjbq6jscrjumj94K2TDZEgbmWGKjE6kFCiV2RpSFKO0E?=
 =?us-ascii?Q?bP3l3t3Yew0JZx145IH2VD7jmGZJxqY1/FMqagDRwANjuo6tptA5BGNFD3+c?=
 =?us-ascii?Q?pbXq9ENFW0VGWKCwM9gbegUgF1QExUyNPd+U22uPdXg+qh05dTV6ntIJShNJ?=
 =?us-ascii?Q?ZkEC2ybCNR2/R/dQrdd9eDjffYSAXOQUpHa/UVKOMXKzPbmYUUGNjX9Xui9k?=
 =?us-ascii?Q?mB7sY8POXZkBHFM/RHU7ajhBsE/KwHWEpggZUKgkagiDUetZnZiqAlLIUra2?=
 =?us-ascii?Q?2DwS72VciLce7eIOHTnmI9ZaTXT4Y1vRvM20IoaTqy/yZP+0pc+MMISP7NDE?=
 =?us-ascii?Q?d4omJLISqRrwoMUdb2K5lloUYjno9ZKV4AR2u7eOoUSBAbkUZ+Eo9znpkN72?=
 =?us-ascii?Q?LVT78QkIx2kpeKp0A8ElukaXmy9GxOAAKbvZjAHYIPsPOMk8pjQnghyr1w3j?=
 =?us-ascii?Q?/cYBPkALCxFJc2aODkui4o59rLwqPRxI9JjvFgDMmjY4ALPYwciVwHEXNJNJ?=
 =?us-ascii?Q?Y9zNd7DD8N/2uTralR9kvtOS5r6VQmCUHZ1Q8aVguVbWNLU7VubNdrZrRpJZ?=
 =?us-ascii?Q?0ix53TUaLgYKBJnfspTOZ8FW5/F/fKiG0W4hX6zy5V9xqmgXiGdJo1L9HWUd?=
 =?us-ascii?Q?Q99Lqp/d5A=3D=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: 27490acf-3b79-49e6-6b8e-08df59e0c351
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 12:49:59.6398
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xuZRWEOHLBlY4SRaDo1lWac/DEgp0adtkbDLoYUX4aRHK2i76qFmsc/h2G5I/O5Uf75/evEuSTrZ8TjPpugNOkiune38Cv69+STaJPHm3g8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0P189MB2201
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 12:51:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252793
Content-Type: text/plain; charset="utf-8"

The patch only adds text files describing the install-bootstrap-headers
method, which was dropped with the previous patch. The files are not
installed.

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...ss-building-and-testing-instructions.patch | 616 ------------------
 meta/recipes-core/glibc/glibc_2.44.bb         |   1 -
 2 files changed, 617 deletions(-)
 delete mode 100644 meta/recipes-core/glibc/glibc/0009-eglibc-Cross-buildin=
g-and-testing-instructions.patch

diff --git a/meta/recipes-core/glibc/glibc/0009-eglibc-Cross-building-and-t=
esting-instructions.patch b/meta/recipes-core/glibc/glibc/0009-eglibc-Cross=
-building-and-testing-instructions.patch
deleted file mode 100644
index 4fdc3c6596e..00000000000
--- a/meta/recipes-core/glibc/glibc/0009-eglibc-Cross-building-and-testing-=
instructions.patch
+++ /dev/null
@@ -1,616 +0,0 @@
-From d1186e02e67f4c839e2b286c3dca01b9d86f66eb Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Wed, 18 Mar 2015 00:42:58 +0000
-Subject: [PATCH] eglibc: Cross building and testing instructions
-
-Ported from eglibc
-Upstream-Status: Pending
-
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- GLIBC.cross-building | 383 +++++++++++++++++++++++++++++++++++++++++++
- GLIBC.cross-testing  | 205 +++++++++++++++++++++++
- 2 files changed, 588 insertions(+)
- create mode 100644 GLIBC.cross-building
- create mode 100644 GLIBC.cross-testing
-
-diff --git a/GLIBC.cross-building b/GLIBC.cross-building
-new file mode 100644
-index 0000000000..e6e0da1aaf
---- /dev/null
-+++ b/GLIBC.cross-building
-@@ -0,0 +1,383 @@
-+                                                        -*- mode: text -*=
-
-+
-+                        Cross-Compiling GLIBC
-+                  Jim Blandy <jimb@codesourcery.com>
-+
-+
-+Introduction
-+
-+Most GNU tools have a simple build procedure: you run their
-+'configure' script, and then you run 'make'.  Unfortunately, the
-+process of cross-compiling the GNU C library is quite a bit more
-+involved:
-+
-+1) Build a cross-compiler, with certain facilities disabled.
-+
-+2) Configure the C library using the compiler you built in step 1).
-+   Build a few of the C run-time object files, but not the rest of the
-+   library.  Install the library's header files and the run-time
-+   object files, and create a dummy libc.so.
-+
-+3) Build a second cross-compiler, using the header files and object
-+   files you installed in step 2.
-+
-+4) Configure, build, and install a fresh C library, using the compiler
-+   built in step 3.
-+
-+5) Build a third cross-compiler, based on the C library built in step 4.
-+
-+The reason for this complexity is that, although GCC and the GNU C
-+library are distributed separately, they are not actually independent
-+of each other: GCC requires the C library's headers and some object
-+files to compile its own libraries, while the C library depends on
-+GCC's libraries.  GLIBC includes features and bug fixes to the stock
-+GNU C library that simplify this process, but the fundamental
-+interdependency stands.
-+
-+In this document, we explain how to cross-compile an GLIBC/GCC pair
-+from source.  Our intended audience is developers who are already
-+familiar with the GNU toolchain and comfortable working with
-+cross-development tools.  While we do present a worked example to
-+accompany the explanation, for clarity's sake we do not cover many of
-+the options available to cross-toolchain users.
-+
-+
-+Preparation
-+
-+GLIBC requires recent versions of the GNU binutils, GCC, and the
-+Linux kernel.  The web page <http://www.eglibc.org/prerequisites>
-+documents the current requirements, and lists patches needed for
-+certain target architectures.  As of this writing, these build
-+instructions have been tested with binutils 2.22.51, GCC 4.6.2,
-+and Linux 3.1.
-+
-+First, let's set some variables, to simplify later commands.  We'll
-+build GLIBC and GCC for an ARM target, known to the Linux kernel
-+as 'arm', and we'll do the build on an Intel x86_64 Linux box:
-+
-+    $ build=3Dx86_64-pc-linux-gnu
-+    $ host=3D$build
-+    $ target=3Darm-none-linux-gnueabi
-+    $ linux_arch=3Darm
-+
-+We're using the aforementioned versions of Binutils, GCC, and Linux:
-+
-+    $ binutilsv=3Dbinutils-2.22.51
-+    $ gccv=3Dgcc-4.6.2
-+    $ linuxv=3Dlinux-3.1
-+
-+We're carrying out the entire process under '~/cross-build', which
-+contains unpacked source trees for binutils, gcc, and linux kernel,
-+along with GLIBC svn trunk (which can be checked-out with
-+'svn co http://www.eglibc.org/svn/trunk eglibc'):
-+
-+    $ top=3D$HOME/cross-build/$target
-+    $ src=3D$HOME/cross-build/src
-+    $ ls $src
-+    binutils-2.22.51  glibc  gcc-4.6.2  linux-3.1
-+
-+We're going to place our build directories in a subdirectory 'obj',
-+we'll install the cross-development toolchain in 'tools', and we'll
-+place our sysroot (containing files to be installed on the target
-+system) in 'sysroot':
-+
-+    $ obj=3D$top/obj
-+    $ tools=3D$top/tools
-+    $ sysroot=3D$top/sysroot
-+
-+
-+Binutils
-+
-+Configuring and building binutils for the target is straightforward:
-+
-+    $ mkdir -p $obj/binutils
-+    $ cd $obj/binutils
-+    $ $src/$binutilsv/configure \
-+    >     --target=3D$target \
-+    >     --prefix=3D$tools \
-+    >     --with-sysroot=3D$sysroot
-+    $ make
-+    $ make install
-+
-+
-+The First GCC
-+
-+For our work, we need a cross-compiler targeting an ARM Linux
-+system.  However, that configuration includes the shared library
-+'libgcc_s.so', which is compiled against the GLIBC headers (which we
-+haven't installed yet) and linked against 'libc.so' (which we haven't
-+built yet).
-+
-+Fortunately, there are configuration options for GCC which tell it not
-+to build 'libgcc_s.so'.  The '--without-headers' option is supposed to
-+take care of this, but its implementation is incomplete, so you must
-+also configure with the '--with-newlib' option.  While '--with-newlib'
-+appears to mean "Use the Newlib C library", its effect is to tell the
-+GCC build machinery, "Don't assume there is a C library available."
-+
-+We also need to disable some of the libraries that would normally be
-+built along with GCC, and specify that only the compiler for the C
-+language is needed.
-+
-+So, we create a build directory, configure, make, and install.
-+
-+    $ mkdir -p $obj/gcc1
-+    $ cd $obj/gcc1
-+    $ $src/$gccv/configure \
-+    >     --target=3D$target \
-+    >     --prefix=3D$tools \
-+    >     --without-headers --with-newlib \
-+    >     --disable-shared --disable-threads --disable-libssp \
-+    >     --disable-libgomp --disable-libmudflap --disable-libquadmath \
-+    >     --disable-decimal-float --disable-libffi \
-+    >     --enable-languages=3Dc
-+    $ PATH=3D$tools/bin:$PATH make
-+    $ PATH=3D$tools/bin:$PATH make install
-+
-+
-+Linux Kernel Headers
-+
-+To configure GLIBC, we also need Linux kernel headers in place.
-+Fortunately, the Linux makefiles have a target that installs them for
-+us.  Since the process does modify the source tree a bit, we make a
-+copy first:
-+
-+    $ cp -r $src/$linuxv $obj/linux
-+    $ cd $obj/linux
-+
-+Now we're ready to install the headers into the sysroot:
-+
-+    $ PATH=3D$tools/bin:$PATH \
-+    > make headers_install \
-+    >      ARCH=3D$linux_arch CROSS_COMPILE=3D$target- \
-+    >      INSTALL_HDR_PATH=3D$sysroot/usr
-+
-+
-+GLIBC Headers and Preliminary Objects
-+
-+Using the cross-compiler we've just built, we can now configure GLIBC
-+well enough to install the headers and build the object files that the
-+full cross-compiler will need:
-+
-+    $ mkdir -p $obj/glibc-headers
-+    $ cd $obj/glibc-headers
-+    $ BUILD_CC=3Dgcc \
-+    > CC=3D$tools/bin/$target-gcc \
-+    > CXX=3D$tools/bin/$target-g++ \
-+    > AR=3D$tools/bin/$target-ar \
-+    > RANLIB=3D$tools/bin/$target-ranlib \
-+    > $src/glibc/libc/configure \
-+    >     --prefix=3D/usr \
-+    >     --with-headers=3D$sysroot/usr/include \
-+    >     --build=3D$build \
-+    >     --host=3D$target \
-+    >     --disable-profile --without-gd --without-cvs \
-+    >     --enable-add-ons=3Dnptl,libidn,../ports
-+
-+The option '--prefix=3D/usr' may look strange, but you should never
-+configure GLIBC with a prefix other than '/usr': in various places,
-+GLIBC's build system checks whether the prefix is '/usr', and does
-+special handling only if that is the case.  Unless you use this
-+prefix, you will get a sysroot that does not use the standard Linux
-+directory layouts and cannot be used as a basis for the root
-+filesystem on your target system compatibly with normal GLIBC
-+installations.
-+
-+The '--with-headers' option tells GLIBC where the Linux headers have
-+been installed.
-+
-+The '--enable-add-ons=3Dnptl,libidn,../ports' option tells GLIBC to look
-+for the listed glibc add-ons. Most notably the ports add-on (located
-+just above the libc sources in the GLIBC svn tree) is required to
-+support ARM targets.
-+
-+We can now use the 'install-headers' makefile target to install the
-+headers:
-+
-+    $ make install-headers install_root=3D$sysroot \
-+    >                      install-bootstrap-headers=3Dyes
-+
-+The 'install_root' variable indicates where the files should actually
-+be installed; its value is treated as the parent of the '--prefix'
-+directory we passed to the configure script, so the headers will go in
-+'$sysroot/usr/include'.  The 'install-bootstrap-headers' variable
-+requests special handling for certain tricky header files.
-+
-+Next, there are a few object files needed to link shared libraries,
-+which we build and install by hand:
-+
-+    $ mkdir -p $sysroot/usr/lib
-+    $ make csu/subdir_lib
-+    $ cp csu/crt1.o csu/crti.o csu/crtn.o $sysroot/usr/lib
-+
-+Finally, 'libgcc_s.so' requires a 'libc.so' to link against.  However,
-+since we will never actually execute its code, it doesn't matter what
-+it contains.  So, treating '/dev/null' as a C source file, we produce
-+a dummy 'libc.so' in one step:
-+
-+    $ $tools/bin/$target-gcc -nostdlib -nostartfiles -shared -x c /dev/nu=
ll \
-+    >                        -o $sysroot/usr/lib/libc.so
-+
-+
-+The Second GCC
-+
-+With the GLIBC headers and selected object files installed, we can
-+now build a GCC that is capable of compiling GLIBC.  We configure,
-+build, and install the second GCC, again building only the C compiler,
-+and avoiding libraries we won't use:
-+
-+    $ mkdir -p $obj/gcc2
-+    $ cd $obj/gcc2
-+    $ $src/$gccv/configure \
-+    >     --target=3D$target \
-+    >     --prefix=3D$tools \
-+    >     --with-sysroot=3D$sysroot \
-+    >     --disable-libssp --disable-libgomp --disable-libmudflap \
-+    >     --disable-libffi --disable-libquadmath \
-+    >     --enable-languages=3Dc
-+    $ PATH=3D$tools/bin:$PATH make
-+    $ PATH=3D$tools/bin:$PATH make install
-+
-+
-+GLIBC, Complete
-+
-+With the second compiler built and installed, we're now ready for the
-+full GLIBC build:
-+
-+    $ mkdir -p $obj/glibc
-+    $ cd $obj/glibc
-+    $ BUILD_CC=3Dgcc \
-+    > CC=3D$tools/bin/$target-gcc \
-+    > CXX=3D$tools/bin/$target-g++ \
-+    > AR=3D$tools/bin/$target-ar \
-+    > RANLIB=3D$tools/bin/$target-ranlib \
-+    > $src/glibc/libc/configure \
-+    >     --prefix=3D/usr \
-+    >     --with-headers=3D$sysroot/usr/include \
-+    >     --with-kconfig=3D$obj/linux/scripts/kconfig \
-+    >     --build=3D$build \
-+    >     --host=3D$target \
-+    >     --disable-profile --without-gd --without-cvs \
-+    >     --enable-add-ons=3Dnptl,libidn,../ports
-+
-+Note the additional '--with-kconfig' option. This tells GLIBC where to
-+find the host config tools used by the kernel 'make config' and 'make
-+menuconfig'.  These tools can be re-used by GLIBC for its own 'make
-+*config' support, which will create 'option-groups.config' for you.
-+But first make sure those tools have been built by running some
-+dummy 'make *config' calls in the kernel directory:
-+
-+    $ cd $obj/linux
-+    $ PATH=3D$tools/bin:$PATH make config \
-+    >      ARCH=3D$linux_arch CROSS_COMPILE=3D$target- \
-+    $ PATH=3D$tools/bin:$PATH make menuconfig \
-+    >      ARCH=3D$linux_arch CROSS_COMPILE=3D$target- \
-+
-+Now we can configure and build the full GLIBC:
-+
-+    $ cd $obj/glibc
-+    $ PATH=3D$tools/bin:$PATH make defconfig
-+    $ PATH=3D$tools/bin:$PATH make menuconfig
-+    $ PATH=3D$tools/bin:$PATH make
-+    $ PATH=3D$tools/bin:$PATH make install install_root=3D$sysroot
-+
-+At this point, we have a complete GLIBC installation in '$sysroot',
-+with header files, library files, and most of the C runtime startup
-+files in place.
-+
-+
-+The Third GCC
-+
-+Finally, we recompile GCC against this full installation, enabling
-+whatever languages and libraries we would like to use:
-+
-+    $ mkdir -p $obj/gcc3
-+    $ cd $obj/gcc3
-+    $ $src/$gccv/configure \
-+    >     --target=3D$target \
-+    >     --prefix=3D$tools \
-+    >     --with-sysroot=3D$sysroot \
-+    >     --enable-__cxa_atexit \
-+    >     --disable-libssp --disable-libgomp --disable-libmudflap \
-+    >     --enable-languages=3Dc,c++
-+    $ PATH=3D$tools/bin:$PATH make
-+    $ PATH=3D$tools/bin:$PATH make install
-+
-+The '--enable-__cxa_atexit' option tells GCC what sort of C++
-+destructor support to expect from the C library; it's required with
-+GLIBC.
-+
-+And since GCC's installation process isn't designed to help construct
-+sysroot trees, we must manually copy certain libraries into place in
-+the sysroot.
-+
-+    $ cp -d $tools/$target/lib/libgcc_s.so* $sysroot/lib
-+    $ cp -d $tools/$target/lib/libstdc++.so* $sysroot/usr/lib
-+
-+
-+Trying Things Out
-+
-+At this point, '$tools' contains a cross toolchain ready to use
-+the GLIBC installation in '$sysroot':
-+
-+    $ cat > hello.c <<EOF
-+    > #include <stdio.h>
-+    > int
-+    > main (int argc, char **argv)
-+    > {
-+    >   puts ("Hello, world!");
-+    >   return 0;
-+    > }
-+    > EOF
-+    $ $tools/bin/$target-gcc -Wall hello.c -o hello
-+    $ cat > c++-hello.cc <<EOF
-+    > #include <iostream>
-+    > int
-+    > main (int argc, char **argv)
-+    > {
-+    >   std::cout << "Hello, C++ world!" << std::endl;
-+    >   return 0;
-+    > }
-+    > EOF
-+    $ $tools/bin/$target-g++ -Wall c++-hello.cc -o c++-hello
-+
-+
-+We can use 'readelf' to verify that these are indeed executables for
-+our target, using our dynamic linker:
-+
-+    $ $tools/bin/$target-readelf -hl hello
-+    ELF Header:
-+    ...
-+      Type:                              EXEC (Executable file)
-+      Machine:                           ARM
-+
-+    ...
-+    Program Headers:
-+      Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg A=
lign
-+      PHDR           0x000034 0x10000034 0x10000034 0x00100 0x00100 R E 0=
x4
-+      INTERP         0x000134 0x00008134 0x00008134 0x00013 0x00013 R   0=
x1
-+          [Requesting program interpreter: /lib/ld-linux.so.3]
-+      LOAD           0x000000 0x00008000 0x00008000 0x0042c 0x0042c R E 0=
x8000
-+    ...
-+
-+Looking at the dynamic section of the installed 'libgcc_s.so', we see
-+that the 'NEEDED' entry for the C library does include the '.6'
-+suffix, indicating that was linked against our fully build GLIBC, and
-+not our dummy 'libc.so':
-+
-+    $ $tools/bin/$target-readelf -d $sysroot/lib/libgcc_s.so.1
-+    Dynamic section at offset 0x1083c contains 24 entries:
-+      Tag        Type                         Name/Value
-+     0x00000001 (NEEDED)                     Shared library: [libc.so.6]
-+     0x0000000e (SONAME)                     Library soname: [libgcc_s.so=
.1]
-+    ...
-+
-+
-+And on the target machine, we can run our programs:
-+
-+    $ $sysroot/lib/ld.so.1 --library-path $sysroot/lib:$sysroot/usr/lib \
-+    > ./hello
-+    Hello, world!
-+    $ $sysroot/lib/ld.so.1 --library-path $sysroot/lib:$sysroot/usr/lib \
-+    > ./c++-hello
-+    Hello, C++ world!
-diff --git a/GLIBC.cross-testing b/GLIBC.cross-testing
-new file mode 100644
-index 0000000000..b67b468466
---- /dev/null
-+++ b/GLIBC.cross-testing
-@@ -0,0 +1,205 @@
-+                                                        -*- mode: text -*=
-
-+
-+                      Cross-Testing With GLIBC
-+                  Jim Blandy <jimb@codesourcery.com>
-+
-+
-+Introduction
-+
-+Developers writing software for embedded systems often use a desktop
-+or other similarly capable computer for development, but need to run
-+tests on the embedded system, or perhaps on a simulator.  When
-+configured for cross-compilation, the stock GNU C library simply
-+disables running tests altogether: the command 'make tests' builds
-+test programs, but does not run them.  GLIBC, however, provides
-+facilities for compiling tests and generating data files on the build
-+system, but running the test programs themselves on a remote system or
-+simulator.
-+
-+
-+Test environment requirements
-+
-+The test environment must meet certain conditions for GLIBC's
-+cross-testing facilities to work:
-+
-+- Shared filesystems.  The 'build' system, on which you configure and
-+  compile GLIBC, and the 'host' system, on which you intend to run
-+  GLIBC, must share a filesystem containing the GLIBC build and
-+  source trees.  Files must appear at the same paths on both systems.
-+
-+- Remote-shell like invocation.  There must be a way to run a program
-+  on the host system from the build system, passing it properly quoted
-+  command-line arguments, setting environment variables, and
-+  inheriting the caller's standard input and output.
-+
-+
-+Usage
-+
-+To use GLIBC's cross-testing support, provide values for the
-+following Make variables when you invoke 'make':
-+
-+- cross-test-wrapper
-+
-+  This should be the name of the cross-testing wrapper command, along
-+  with any arguments.
-+
-+- cross-localedef
-+
-+  This should be the name of a cross-capable localedef program, like
-+  that included in the GLIBC 'localedef' module, along with any
-+  arguments needed.
-+
-+These are each explained in detail below.
-+
-+
-+The Cross-Testing Wrapper
-+
-+To run test programs reliably, the stock GNU C library takes care to
-+ensure that test programs use the newly compiled dynamic linker and
-+shared libraries, and never the host system's installed libraries.  To
-+accomplish this, it runs the tests by explicitly invoking the dynamic
-+linker from the build tree, passing it a list of build tree
-+directories to search for shared libraries, followed by the name of
-+the executable to run and its arguments.
-+
-+For example, where one might normally run a test program like this:
-+
-+    $ ./tst-foo arg1 arg2
-+
-+the GNU C library might run that program like this:
-+
-+    $ $objdir/elf/ld-linux.so.3 --library-path $objdir \
-+      ./tst-foo arg1 arg2
-+
-+(where $objdir is the path to the top of the build tree, and the
-+trailing backslash indicates a continuation of the command).  In other
-+words, each test program invocation is 'wrapped up' inside an explicit
-+invocation of the dynamic linker, which must itself execute the test
-+program, having loaded shared libraries from the appropriate
-+directories.
-+
-+To support cross-testing, GLIBC allows the developer to optionally
-+set the 'cross-test-wrapper' Make variable to another wrapper command,
-+to which it passes the entire dynamic linker invocation shown above as
-+arguments.  For example, if the developer supplies a wrapper of
-+'my-wrapper hostname', then GLIBC would run the test above as
-+follows:
-+
-+    $ my-wrapper hostname \
-+      $objdir/elf/ld-linux.so.3 --library-path $objdir \
-+      ./tst-foo arg1 arg2
-+
-+The 'my-wrapper' command is responsible for executing the command
-+given on the host system.
-+
-+Since tests are run in varying directories, the wrapper should either
-+be in your command search path, or 'cross-test-wrapper' should give an
-+absolute path for the wrapper.
-+
-+The wrapper must meet several requirements:
-+
-+- It must preserve the current directory.  As explained above, the
-+  build directory tree must be visible on both the build and host
-+  systems, at the same path.  The test wrapper must ensure that the
-+  current directory it inherits is also inherited by the dynamic
-+  linker (and thus the test program itself).
-+
-+- It must preserve environment variables' values.  Many GLIBC tests
-+  set environment variables for test runs; in native testing, it
-+  invokes programs like this:
-+
-+    $ GCONV_PATH=3D$objdir/iconvdata \
-+      $objdir/elf/ld-linux.so.3 --library-path $objdir \
-+      ./tst-foo arg1 arg2
-+
-+  With the cross-testing wrapper, that invocation becomes:
-+
-+    $ GCONV_PATH=3D$objdir/iconvdata \
-+      my-wrapper hostname \
-+      $objdir/elf/ld-linux.so.3 --library-path $objdir \
-+      ./tst-foo arg1 arg2
-+
-+  Here, 'my-wrapper' must ensure that the value it sees for
-+  'GCONV_PATH' will be seen by the dynamic linker, and thus 'tst-foo'
-+  itself.  (The wrapper supplied with GLIBC simply preserves the
-+  values of *all* enviroment variables, with a fixed set of
-+  exceptions.)
-+
-+  If your wrapper is a shell script, take care to correctly propagate
-+  environment variables whose values contain spaces and shell
-+  metacharacters.
-+
-+- It must pass the command's arguments, unmodified.  The arguments
-+  seen by the test program should be exactly those seen by the wrapper
-+  (after whatever arguments are given to the wrapper itself).  The
-+  GLIBC test framework performs all needed shell word splitting and
-+  expansion (wildcard expansion, parameter substitution, and so on)
-+  before invoking the wrapper; further expansion may break the tests.
-+
-+
-+The 'cross-test-ssh.sh' script
-+
-+If you want to use 'ssh' (or something sufficiently similar) to run
-+test programs on your host system, GLIBC includes a shell script,
-+'scripts/cross-test-ssh.sh', which you can use as your wrapper
-+command.  This script takes care of setting the test command's current
-+directory, propagating environment variable values, and carrying
-+command-line arguments, all across an 'ssh' connection.  You may even
-+supply an alternative to 'ssh' on the command line, if needed.
-+
-+For more details, pass 'cross-test-ssh.sh' the '--help' option.
-+
-+
-+The Cross-Compiling Locale Definition Command
-+
-+Some GLIBC tests rely on locales generated especially for the test
-+process.  In a native configuration, these tests simply run the
-+'localedef' command built by the normal GLIBC build process,
-+'locale/localedef', to process and install their locales.  However, in
-+a cross-compiling configuration, this 'localedef' is built for the
-+host system, not the build system, and since it requires quite a bit
-+of memory to run (we have seen it fail on systems with 64MiB of
-+memory), it may not be practical to run it on the host system.
-+
-+If set, GLIBC uses the 'cross-localedef' Make variable as the command
-+to run on the build system to process and install locales.  The
-+localedef program built from the GLIBC 'localedef' module is
-+suitable.
-+
-+The value of 'cross-localedef' may also include command-line arguments
-+to be passed to the program; if you are using GLIBC's 'localedef',
-+you may include endianness and 'uint32_t' alignment arguments here.
-+
-+
-+Example
-+
-+In developing GLIBC's cross-testing facility, we invoked 'make' with
-+the following script:
-+
-+    #!/bin/sh
-+
-+    srcdir=3D...
-+    test_hostname=3D...
-+    localedefdir=3D...
-+    cross_gxx=3D...-g++
-+
-+    wrapper=3D"$srcdir/scripts/cross-test-ssh.sh $test_hostname"
-+    localedef=3D"$localedefdir/localedef --little-endian --uint32-align=
=3D4"
-+
-+    make cross-test-wrapper=3D"$wrapper" \
-+         cross-localedef=3D"$localedef" \
-+         CXX=3D"$cross_gxx" \
-+         "$@"
-+
-+
-+Other Cross-Testing Concerns
-+
-+Here are notes on some other issues which you may encounter in running
-+the GLIBC tests in a cross-compiling environment:
-+
-+- Some tests require a C++ cross-compiler; you should set the 'CXX'
-+  Make variable to the name of an appropriate cross-compiler.
-+
-+- Some tests require access to libstdc++.so.6 and libgcc_s.so.1; we
-+  simply place copies of these libraries in the top GLIBC build
-+  directory.
diff --git a/meta/recipes-core/glibc/glibc_2.44.bb b/meta/recipes-core/glib=
c/glibc_2.44.bb
index d01bc8d9251..ee0a38ba26e 100644
--- a/meta/recipes-core/glibc/glibc_2.44.bb
+++ b/meta/recipes-core/glibc/glibc_2.44.bb
@@ -47,7 +47,6 @@ SRC_URI =3D  "${GLIBC_GIT_URI};branch=3D${SRCBRANCH};name=
=3Dglibc \
            \
            ${NATIVESDKFIXES} \
            file://0008-yes-within-the-path-sets-wrong-config-variables.pat=
ch \
-           file://0009-eglibc-Cross-building-and-testing-instructions.patc=
h \
            file://0011-eglibc-Resolve-__fpscr_values-on-SH4.patch \
            file://0012-eglibc-Forward-port-cross-locale-generation-support=
.patch \
            file://0013-localedef-add-to-archive-uses-a-hard-coded-locale-p=
a.patch \
