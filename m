Received: from MRWPR03CU001.outbound.protection.outlook.com (MRWPR03CU001.outbound.protection.outlook.com [40.107.130.63])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20183.1797513250642899163
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 05:14:11 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@est.tech header.s=selector1 header.b=BKwZ9fcn;
 spf=pass (domain: est.tech, ip: 40.107.130.63, mailfrom: jaipaul.cheernam@est.tech)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hcd10yeODO0Y0qMw0v6Q66qvXxXRl8MaRoMonf8btm7b7pq/nixRy5zJWaQBDGnYe1/M9853PFiJlcnzDQGm9JPdS4fdbZO8/1UkzlM4QizNK1N4uP+g3ellXFB6tTtRTH5C9yDSRUjezMMTanHajWTvZEJjh6vn4PKPyp2mKe0X/u4D03PzqnqEYHpTaU7ZCYdjAjJeAdY5h8Ypoh477mnvzrch9IzebbTqJj4VM1c37d5AHkAR62tsHm/vqk7HPIp+ABkUsatoIm5lkADlsKggwU2YlmHTrA1jd54ACEuHYNSmFiPcNQgfY/fO3aZZ8KTgyu3ixh4SgrBJi1XZsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=syteg3iSQnlrjZwEC17lGUpwjkIvB0TG7zxaUEc3czw=;
 b=Q8TF8oyqJAv7RZkgBlAlzuFdN4zu9P7yOe7SbOJw56k9TK86Sd+LLm6B/cnsz6jElAFbdiK11dHYteXuwMCNQRyyFmVoR9YfQc60TAn58ajdUmr6vhJhcNOXeLPi1zrID5cXPq0ivd+CH5hQ7SokaUhI3Hroy1ZO/iJ8fMCtPCV9iZCGVN3BIbYkrB7YhsRRGscWVL6w5PgcHojq0nniTg28HqatkKQvElA0zRum6FF1eVLkI5H51uefY+0MDgx6KtP6BTyPdb3wm1M2QIpJdD+Cemia99lDdvgf5TjJ6EwfF8KBJosu/mBXilwQJSeDUo9MVVZ/f2Z/eortOPbwww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=est.tech; dmarc=pass action=none header.from=est.tech;
 dkim=pass header.d=est.tech; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=est.tech; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=syteg3iSQnlrjZwEC17lGUpwjkIvB0TG7zxaUEc3czw=;
 b=BKwZ9fcnixqItEHQlfP8xT+UqKo3W/2TpvHZ3LOotELn7jTmXtSNhE6HPT4tMv5mc4fnXL0coweBRtpgtb4o/VXn4pV0QHNeoEYkzSLTwS9yQBQeT9ElblVCQxd77onQQCn90+rpcfK1TVNgPGmihc1w6GANG1WF8PbV+lTAKmIZzuuFje2EuCu2jH9ipejklOHQrc5n86hVm5gZ9Fm3h4PNpe/lpvLn2nUG++QI79c2XbmskyvwAWbbBjie4peLtk+I8idTKVS30c04i9AwKob/dpYt2pv4GWkuNDAE1aku1ywnmujhIvN241DVnrSAHtTSeuvI7aYnxcsBLOOn0g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=est.tech;
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM (2603:10a6:20b:6c0::19)
 by AS8P189MB2000.EURP189.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 17 Dec 2026
 13:14:05 +0000
Received: from AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb]) by AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 ([fe80::bc97:3847:8f02:acb%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 13:14:05 +0000
From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
To: openembedded-core@lists.openembedded.org
CC: Khem Raj <raj.khem@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Subject: [PATCH v2 1/2] glibc: ship cross-building/testing docs as files instead of a patch
Date: Thu, 17 Dec 2026 14:13:43 +0100
Message-ID: <20261217131344.37611-1-jaipaul.cheernam@est.tech>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: LO4P123CA0096.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:191::11) To AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:6c0::19)
Return-Path: jaipaul.cheernam@est.tech
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6P189MB3107:EE_|AS8P189MB2000:EE_
X-MS-PublicTrafficType: Email
client-request-id: 442e508a-f91e-4dda-ab1c-e2be5beb72bc
request-id: ad15b8c6-096d-4884-0bce-08df5c3fa011
X-MS-Office365-Filtering-Correlation-Id: ad15b8c6-096d-4884-0bce-08df5c3fa011
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|376014|366016|261009220027099003|18002099003|261102123227099003|10067099003|260925021311599003|260925022911599003|260925021911599003|261026121527099003|261021121427099003|261021123027099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261009223027099003|261009221727099003|6133799003|11063799006|56012099006|5023799004|261009223327099003|13003099007|3023799007|261009221227099003;
X-Microsoft-Antispam-Message-Info: PuegH4ZTxo6iXmrmLVCoF++J5f8E1FwSRtTkswgSVivfx3Et1CZb2x7DWw2iDxvazsw+JPheIFz4BesHpvVbxHa59WMYVP2PIeTZsX6+e49zukSH6qjb92E1o4Dg6YwVxkmyZ11Cal5lW2agVVj2pGrnwnmtvcIHt3RrPSb7uAMCqoWF3y0m53lZABcr/6HKpa/e/aNSjuEsVfN32gd/GuRUd5Lo8yWoXnmt8ejucOMh6MhE/mVACnPto2R2o2ngBnfPc4BkVddFns/ZIrztjWX0HbDI//bm/EzuGgFgAYCMfKUex3eJlZZieA+WRJIT9akm79mRxyksS1WIXpKkH+uaS6+/7SHkFwtbP5KZzENha42KLlg0u4e3/Z3etrHKPBNHeKrCFewXYvKam+C+XGoPDjVTBIVHyIkPu63ZijnF8ze5luL0aoKR4C7tPP8Sp4JnQp9wz2SsBLWAjCeZDc8vyqV4V1OoT3SgY6PhmjhTu/M+jdP0zzHbP8HmH2PvhIUJ+RStr5+uOhMvHu3NRkSWplO+qSrMAp2FTcmbPfVp5tcCsR8Vui3jpAIGnsBF0Tak3OqLOY34Z4ha+zKh4heHjnLUBOYxkdWzs48meJ9cBFIMwncLvte+Hv9QpxzI
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(261009220027099003)(18002099003)(261102123227099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261026121527099003)(261021121427099003)(261021123027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261009223027099003)(261009221727099003)(6133799003)(11063799006)(56012099006)(5023799004)(261009223327099003)(13003099007)(3023799007)(261009221227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+LA0i48AoXOQdb9ld9L8ymQ//azG1SOK7lUqcjCFhCF4QhL2x2NuRGJvdTVr?=
 =?us-ascii?Q?+7JWCYU6LE+1Q2FFczf36T9Uw9AQ+K67jYVyj2+4DzmVTyAI9qthEAJ+Z8o8?=
 =?us-ascii?Q?HAO0njQ+NR+WGA/IlgBjLlINvZ7Az/g9hi8tVTwffDqhr4tzZYbh6d7yqznU?=
 =?us-ascii?Q?DAqcrepHPFqSQhMlRQSPtZV/jGMrS28sVWh+lES7l6QwDDS1FhC0gBY9mp4p?=
 =?us-ascii?Q?jdiDYLMY4546if1Q914M+2R+pGk6Dv+hIiyHEXvtQqAEKyNmkBqwcjDtRMo2?=
 =?us-ascii?Q?cl9Cue6bS0UKng2bHY/aR2do6LEgS6NPMDil/FqyXO+OkR7QCA+uNtA6Woat?=
 =?us-ascii?Q?Fx7mmzTeRTiy/Elp4YtjtDg0qepVE7pmH+AFknWG3C3dHiwtYA0q4mzGFh64?=
 =?us-ascii?Q?Kz77eyVG/L0dMLoJF2Pa/JboLr+aJg1aheIKkPlPqQ92vYIlnZr9Ew/WYxV3?=
 =?us-ascii?Q?dJwXGtHybVIIJm9kihlJT5fg5VKysuJ12QI89tmSKrMRcCRMLXyHJeYKS81W?=
 =?us-ascii?Q?l/0CnHoBMMQFPzjkIAKsRhB3K9uNcqRukh2EABY4UoJJeYqhxAMgBaJqcfd/?=
 =?us-ascii?Q?uy3+6N5LFE97+0L4JIQd333At8QTkcYWbpJT8DEX+I51M8WvtPtI0UGMKN6m?=
 =?us-ascii?Q?7Dy0uRYnyF3iAf2k1pVZ/dT4SQI0+PfuwOB6fnoAMrXhir8S0ljRrop7jrFM?=
 =?us-ascii?Q?yEnPNyZBnf2ZqVKt97eJoDRJQmJgAh30592lKEy6NdsYRnljMVIHmpmP3L7U?=
 =?us-ascii?Q?dEh/gCpRj4TjW5k1za5LL7PkdVV+nIdDRLB7B/iEfQjoQwyi0CNHi6uob/kQ?=
 =?us-ascii?Q?wdOEVqY9370ekaujqIWeAsZsKQjatPQdsTlg70RqmKhdPPu32LCIxRWG3kzA?=
 =?us-ascii?Q?+3+jNln6ELPv9IYz/DE3FhloBwGzcFrT+vxGOGmKvODeJr1tVIM2gtMhkNA8?=
 =?us-ascii?Q?+5pri9PaEg2Z/jsgUtmXX6kDOyshGLehL/4pemgvLi9aWqFMlzvjnuhAk1RN?=
 =?us-ascii?Q?rkDQji1A+juWNiyvipw0wuxoArTnTsHN5gddqX6yf3n9V3x7rSJJJmV7b5U8?=
 =?us-ascii?Q?lWvb0rqQGZxyVhWXWBIXGpnpCjHEJgvE9yZqiZQ3ArsxDP3svNNKMHJHlWCA?=
 =?us-ascii?Q?PYciAG/2JvzaJC7+/aoUY9jYUxc7v7Jt9rVYEvn56RU6Miabrtjt/HnycBDx?=
 =?us-ascii?Q?XApVAm4fCSrWQ6qZNLVAKGCa+hbb/gEdJpOy3oaUaDEFK5knaE/PKuA66wf8?=
 =?us-ascii?Q?BYG9hUNcfqjzuDZyHrEFCU+4WowRlAGh4AAcaRtWH78roPlMI+P+uBBDQPgx?=
 =?us-ascii?Q?JrBoOBfiEp8zAuydMVeAr9iGJ3PPvYHTglPY5lY1TlsSBhAclS/1dJ5zAlo4?=
 =?us-ascii?Q?459VnuuZdS7zP+sKcyjRtGoCuTRDjaa5K95tetWy6plCVdAhdjTop2/ZLpU/?=
 =?us-ascii?Q?mWhua8/unJDsrVGt6iiavt/H1zMXTIpF9SdmvNPH15q4+wE64gqRHmpGbjKY?=
 =?us-ascii?Q?Yx3fTdV/qBH6X+rr2b8aSz7XSRmEwmU2FL0xbaqzL9WjEy9W18Vi8CDE2dyW?=
 =?us-ascii?Q?X8NCC1kCGuQXd8SgsjFlboLJKOHTl9WEPKoEXwDWG4UP847/0YvXPg6EA8y9?=
 =?us-ascii?Q?tWoHENdMhKbS//eOqLhGIFk91Wt2g6swv07EkkUxRzTBhQgA0JcQfpDr4ojt?=
 =?us-ascii?Q?Wv2WF8e3UbfsSKsv+WsI9DaMvrsmvS1ZkKFKjNw83Ptk5Wte89lJXfIG9a3n?=
 =?us-ascii?Q?+0GfWIVrR0IWVc8PLt5b9BwWwv7Vxo4=3D?=
X-OriginatorOrg: est.tech
X-MS-Exchange-CrossTenant-Network-Message-Id: ad15b8c6-096d-4884-0bce-08df5c3fa011
X-MS-Exchange-CrossTenant-AuthSource: AM6P189MB3107.EURP189.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 13:14:05.1538
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: d2585e63-66b9-44b6-a76e-4f4b217d97fd
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sbh+H60qgnWbb00cjn3XUTqvDfKpTIEalWdQAJeZ7IEAoNVtfbvbEzq+gJ9Hy9KEVLXhcvdDeJkVH80k/n7KGeahZUChvSTGMCXe0n1GcVg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8P189MB2000
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:14:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253195
Content-Type: text/plain; charset="utf-8"

0009-eglibc-Cross-building-and-testing-instructions.patch only adds two
text files, so carry them as plain files unpacked into ${S} instead.
Content is unchanged.

Suggested-by: Richard Purdie <richard.purdie@linuxfoundation.org>
Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
---
 ...ss-building-and-testing-instructions.patch | 616 ------------------
 .../glibc/glibc/GLIBC.cross-building          | 383 +++++++++++
 .../glibc/glibc/GLIBC.cross-testing           | 205 ++++++
 meta/recipes-core/glibc/glibc_2.44.bb         |   3 +-
 4 files changed, 590 insertions(+), 617 deletions(-)
 delete mode 100644 meta/recipes-core/glibc/glibc/0009-eglibc-Cross-buildin=
g-and-testing-instructions.patch
 create mode 100644 meta/recipes-core/glibc/glibc/GLIBC.cross-building
 create mode 100644 meta/recipes-core/glibc/glibc/GLIBC.cross-testing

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
diff --git a/meta/recipes-core/glibc/glibc/GLIBC.cross-building b/meta/reci=
pes-core/glibc/glibc/GLIBC.cross-building
new file mode 100644
index 00000000000..e6e0da1aaf0
--- /dev/null
+++ b/meta/recipes-core/glibc/glibc/GLIBC.cross-building
@@ -0,0 +1,383 @@
+                                                        -*- mode: text -*-
+
+                        Cross-Compiling GLIBC
+                  Jim Blandy <jimb@codesourcery.com>
+
+
+Introduction
+
+Most GNU tools have a simple build procedure: you run their
+'configure' script, and then you run 'make'.  Unfortunately, the
+process of cross-compiling the GNU C library is quite a bit more
+involved:
+
+1) Build a cross-compiler, with certain facilities disabled.
+
+2) Configure the C library using the compiler you built in step 1).
+   Build a few of the C run-time object files, but not the rest of the
+   library.  Install the library's header files and the run-time
+   object files, and create a dummy libc.so.
+
+3) Build a second cross-compiler, using the header files and object
+   files you installed in step 2.
+
+4) Configure, build, and install a fresh C library, using the compiler
+   built in step 3.
+
+5) Build a third cross-compiler, based on the C library built in step 4.
+
+The reason for this complexity is that, although GCC and the GNU C
+library are distributed separately, they are not actually independent
+of each other: GCC requires the C library's headers and some object
+files to compile its own libraries, while the C library depends on
+GCC's libraries.  GLIBC includes features and bug fixes to the stock
+GNU C library that simplify this process, but the fundamental
+interdependency stands.
+
+In this document, we explain how to cross-compile an GLIBC/GCC pair
+from source.  Our intended audience is developers who are already
+familiar with the GNU toolchain and comfortable working with
+cross-development tools.  While we do present a worked example to
+accompany the explanation, for clarity's sake we do not cover many of
+the options available to cross-toolchain users.
+
+
+Preparation
+
+GLIBC requires recent versions of the GNU binutils, GCC, and the
+Linux kernel.  The web page <http://www.eglibc.org/prerequisites>
+documents the current requirements, and lists patches needed for
+certain target architectures.  As of this writing, these build
+instructions have been tested with binutils 2.22.51, GCC 4.6.2,
+and Linux 3.1.
+
+First, let's set some variables, to simplify later commands.  We'll
+build GLIBC and GCC for an ARM target, known to the Linux kernel
+as 'arm', and we'll do the build on an Intel x86_64 Linux box:
+
+    $ build=3Dx86_64-pc-linux-gnu
+    $ host=3D$build
+    $ target=3Darm-none-linux-gnueabi
+    $ linux_arch=3Darm
+
+We're using the aforementioned versions of Binutils, GCC, and Linux:
+
+    $ binutilsv=3Dbinutils-2.22.51
+    $ gccv=3Dgcc-4.6.2
+    $ linuxv=3Dlinux-3.1
+
+We're carrying out the entire process under '~/cross-build', which
+contains unpacked source trees for binutils, gcc, and linux kernel,
+along with GLIBC svn trunk (which can be checked-out with
+'svn co http://www.eglibc.org/svn/trunk eglibc'):
+
+    $ top=3D$HOME/cross-build/$target
+    $ src=3D$HOME/cross-build/src
+    $ ls $src
+    binutils-2.22.51  glibc  gcc-4.6.2  linux-3.1
+
+We're going to place our build directories in a subdirectory 'obj',
+we'll install the cross-development toolchain in 'tools', and we'll
+place our sysroot (containing files to be installed on the target
+system) in 'sysroot':
+
+    $ obj=3D$top/obj
+    $ tools=3D$top/tools
+    $ sysroot=3D$top/sysroot
+
+
+Binutils
+
+Configuring and building binutils for the target is straightforward:
+
+    $ mkdir -p $obj/binutils
+    $ cd $obj/binutils
+    $ $src/$binutilsv/configure \
+    >     --target=3D$target \
+    >     --prefix=3D$tools \
+    >     --with-sysroot=3D$sysroot
+    $ make
+    $ make install
+
+
+The First GCC
+
+For our work, we need a cross-compiler targeting an ARM Linux
+system.  However, that configuration includes the shared library
+'libgcc_s.so', which is compiled against the GLIBC headers (which we
+haven't installed yet) and linked against 'libc.so' (which we haven't
+built yet).
+
+Fortunately, there are configuration options for GCC which tell it not
+to build 'libgcc_s.so'.  The '--without-headers' option is supposed to
+take care of this, but its implementation is incomplete, so you must
+also configure with the '--with-newlib' option.  While '--with-newlib'
+appears to mean "Use the Newlib C library", its effect is to tell the
+GCC build machinery, "Don't assume there is a C library available."
+
+We also need to disable some of the libraries that would normally be
+built along with GCC, and specify that only the compiler for the C
+language is needed.
+
+So, we create a build directory, configure, make, and install.
+
+    $ mkdir -p $obj/gcc1
+    $ cd $obj/gcc1
+    $ $src/$gccv/configure \
+    >     --target=3D$target \
+    >     --prefix=3D$tools \
+    >     --without-headers --with-newlib \
+    >     --disable-shared --disable-threads --disable-libssp \
+    >     --disable-libgomp --disable-libmudflap --disable-libquadmath \
+    >     --disable-decimal-float --disable-libffi \
+    >     --enable-languages=3Dc
+    $ PATH=3D$tools/bin:$PATH make
+    $ PATH=3D$tools/bin:$PATH make install
+
+
+Linux Kernel Headers
+
+To configure GLIBC, we also need Linux kernel headers in place.
+Fortunately, the Linux makefiles have a target that installs them for
+us.  Since the process does modify the source tree a bit, we make a
+copy first:
+
+    $ cp -r $src/$linuxv $obj/linux
+    $ cd $obj/linux
+
+Now we're ready to install the headers into the sysroot:
+
+    $ PATH=3D$tools/bin:$PATH \
+    > make headers_install \
+    >      ARCH=3D$linux_arch CROSS_COMPILE=3D$target- \
+    >      INSTALL_HDR_PATH=3D$sysroot/usr
+
+
+GLIBC Headers and Preliminary Objects
+
+Using the cross-compiler we've just built, we can now configure GLIBC
+well enough to install the headers and build the object files that the
+full cross-compiler will need:
+
+    $ mkdir -p $obj/glibc-headers
+    $ cd $obj/glibc-headers
+    $ BUILD_CC=3Dgcc \
+    > CC=3D$tools/bin/$target-gcc \
+    > CXX=3D$tools/bin/$target-g++ \
+    > AR=3D$tools/bin/$target-ar \
+    > RANLIB=3D$tools/bin/$target-ranlib \
+    > $src/glibc/libc/configure \
+    >     --prefix=3D/usr \
+    >     --with-headers=3D$sysroot/usr/include \
+    >     --build=3D$build \
+    >     --host=3D$target \
+    >     --disable-profile --without-gd --without-cvs \
+    >     --enable-add-ons=3Dnptl,libidn,../ports
+
+The option '--prefix=3D/usr' may look strange, but you should never
+configure GLIBC with a prefix other than '/usr': in various places,
+GLIBC's build system checks whether the prefix is '/usr', and does
+special handling only if that is the case.  Unless you use this
+prefix, you will get a sysroot that does not use the standard Linux
+directory layouts and cannot be used as a basis for the root
+filesystem on your target system compatibly with normal GLIBC
+installations.
+
+The '--with-headers' option tells GLIBC where the Linux headers have
+been installed.
+
+The '--enable-add-ons=3Dnptl,libidn,../ports' option tells GLIBC to look
+for the listed glibc add-ons. Most notably the ports add-on (located
+just above the libc sources in the GLIBC svn tree) is required to
+support ARM targets.
+
+We can now use the 'install-headers' makefile target to install the
+headers:
+
+    $ make install-headers install_root=3D$sysroot \
+    >                      install-bootstrap-headers=3Dyes
+
+The 'install_root' variable indicates where the files should actually
+be installed; its value is treated as the parent of the '--prefix'
+directory we passed to the configure script, so the headers will go in
+'$sysroot/usr/include'.  The 'install-bootstrap-headers' variable
+requests special handling for certain tricky header files.
+
+Next, there are a few object files needed to link shared libraries,
+which we build and install by hand:
+
+    $ mkdir -p $sysroot/usr/lib
+    $ make csu/subdir_lib
+    $ cp csu/crt1.o csu/crti.o csu/crtn.o $sysroot/usr/lib
+
+Finally, 'libgcc_s.so' requires a 'libc.so' to link against.  However,
+since we will never actually execute its code, it doesn't matter what
+it contains.  So, treating '/dev/null' as a C source file, we produce
+a dummy 'libc.so' in one step:
+
+    $ $tools/bin/$target-gcc -nostdlib -nostartfiles -shared -x c /dev/nul=
l \
+    >                        -o $sysroot/usr/lib/libc.so
+
+
+The Second GCC
+
+With the GLIBC headers and selected object files installed, we can
+now build a GCC that is capable of compiling GLIBC.  We configure,
+build, and install the second GCC, again building only the C compiler,
+and avoiding libraries we won't use:
+
+    $ mkdir -p $obj/gcc2
+    $ cd $obj/gcc2
+    $ $src/$gccv/configure \
+    >     --target=3D$target \
+    >     --prefix=3D$tools \
+    >     --with-sysroot=3D$sysroot \
+    >     --disable-libssp --disable-libgomp --disable-libmudflap \
+    >     --disable-libffi --disable-libquadmath \
+    >     --enable-languages=3Dc
+    $ PATH=3D$tools/bin:$PATH make
+    $ PATH=3D$tools/bin:$PATH make install
+
+
+GLIBC, Complete
+
+With the second compiler built and installed, we're now ready for the
+full GLIBC build:
+
+    $ mkdir -p $obj/glibc
+    $ cd $obj/glibc
+    $ BUILD_CC=3Dgcc \
+    > CC=3D$tools/bin/$target-gcc \
+    > CXX=3D$tools/bin/$target-g++ \
+    > AR=3D$tools/bin/$target-ar \
+    > RANLIB=3D$tools/bin/$target-ranlib \
+    > $src/glibc/libc/configure \
+    >     --prefix=3D/usr \
+    >     --with-headers=3D$sysroot/usr/include \
+    >     --with-kconfig=3D$obj/linux/scripts/kconfig \
+    >     --build=3D$build \
+    >     --host=3D$target \
+    >     --disable-profile --without-gd --without-cvs \
+    >     --enable-add-ons=3Dnptl,libidn,../ports
+
+Note the additional '--with-kconfig' option. This tells GLIBC where to
+find the host config tools used by the kernel 'make config' and 'make
+menuconfig'.  These tools can be re-used by GLIBC for its own 'make
+*config' support, which will create 'option-groups.config' for you.
+But first make sure those tools have been built by running some
+dummy 'make *config' calls in the kernel directory:
+
+    $ cd $obj/linux
+    $ PATH=3D$tools/bin:$PATH make config \
+    >      ARCH=3D$linux_arch CROSS_COMPILE=3D$target- \
+    $ PATH=3D$tools/bin:$PATH make menuconfig \
+    >      ARCH=3D$linux_arch CROSS_COMPILE=3D$target- \
+
+Now we can configure and build the full GLIBC:
+
+    $ cd $obj/glibc
+    $ PATH=3D$tools/bin:$PATH make defconfig
+    $ PATH=3D$tools/bin:$PATH make menuconfig
+    $ PATH=3D$tools/bin:$PATH make
+    $ PATH=3D$tools/bin:$PATH make install install_root=3D$sysroot
+
+At this point, we have a complete GLIBC installation in '$sysroot',
+with header files, library files, and most of the C runtime startup
+files in place.
+
+
+The Third GCC
+
+Finally, we recompile GCC against this full installation, enabling
+whatever languages and libraries we would like to use:
+
+    $ mkdir -p $obj/gcc3
+    $ cd $obj/gcc3
+    $ $src/$gccv/configure \
+    >     --target=3D$target \
+    >     --prefix=3D$tools \
+    >     --with-sysroot=3D$sysroot \
+    >     --enable-__cxa_atexit \
+    >     --disable-libssp --disable-libgomp --disable-libmudflap \
+    >     --enable-languages=3Dc,c++
+    $ PATH=3D$tools/bin:$PATH make
+    $ PATH=3D$tools/bin:$PATH make install
+
+The '--enable-__cxa_atexit' option tells GCC what sort of C++
+destructor support to expect from the C library; it's required with
+GLIBC.
+
+And since GCC's installation process isn't designed to help construct
+sysroot trees, we must manually copy certain libraries into place in
+the sysroot.
+
+    $ cp -d $tools/$target/lib/libgcc_s.so* $sysroot/lib
+    $ cp -d $tools/$target/lib/libstdc++.so* $sysroot/usr/lib
+
+
+Trying Things Out
+
+At this point, '$tools' contains a cross toolchain ready to use
+the GLIBC installation in '$sysroot':
+
+    $ cat > hello.c <<EOF
+    > #include <stdio.h>
+    > int
+    > main (int argc, char **argv)
+    > {
+    >   puts ("Hello, world!");
+    >   return 0;
+    > }
+    > EOF
+    $ $tools/bin/$target-gcc -Wall hello.c -o hello
+    $ cat > c++-hello.cc <<EOF
+    > #include <iostream>
+    > int
+    > main (int argc, char **argv)
+    > {
+    >   std::cout << "Hello, C++ world!" << std::endl;
+    >   return 0;
+    > }
+    > EOF
+    $ $tools/bin/$target-g++ -Wall c++-hello.cc -o c++-hello
+
+
+We can use 'readelf' to verify that these are indeed executables for
+our target, using our dynamic linker:
+
+    $ $tools/bin/$target-readelf -hl hello
+    ELF Header:
+    ...
+      Type:                              EXEC (Executable file)
+      Machine:                           ARM
+
+    ...
+    Program Headers:
+      Type           Offset   VirtAddr   PhysAddr   FileSiz MemSiz  Flg Al=
ign
+      PHDR           0x000034 0x10000034 0x10000034 0x00100 0x00100 R E 0x=
4
+      INTERP         0x000134 0x00008134 0x00008134 0x00013 0x00013 R   0x=
1
+          [Requesting program interpreter: /lib/ld-linux.so.3]
+      LOAD           0x000000 0x00008000 0x00008000 0x0042c 0x0042c R E 0x=
8000
+    ...
+
+Looking at the dynamic section of the installed 'libgcc_s.so', we see
+that the 'NEEDED' entry for the C library does include the '.6'
+suffix, indicating that was linked against our fully build GLIBC, and
+not our dummy 'libc.so':
+
+    $ $tools/bin/$target-readelf -d $sysroot/lib/libgcc_s.so.1
+    Dynamic section at offset 0x1083c contains 24 entries:
+      Tag        Type                         Name/Value
+     0x00000001 (NEEDED)                     Shared library: [libc.so.6]
+     0x0000000e (SONAME)                     Library soname: [libgcc_s.so.=
1]
+    ...
+
+
+And on the target machine, we can run our programs:
+
+    $ $sysroot/lib/ld.so.1 --library-path $sysroot/lib:$sysroot/usr/lib \
+    > ./hello
+    Hello, world!
+    $ $sysroot/lib/ld.so.1 --library-path $sysroot/lib:$sysroot/usr/lib \
+    > ./c++-hello
+    Hello, C++ world!
diff --git a/meta/recipes-core/glibc/glibc/GLIBC.cross-testing b/meta/recip=
es-core/glibc/glibc/GLIBC.cross-testing
new file mode 100644
index 00000000000..b67b468466f
--- /dev/null
+++ b/meta/recipes-core/glibc/glibc/GLIBC.cross-testing
@@ -0,0 +1,205 @@
+                                                        -*- mode: text -*-
+
+                      Cross-Testing With GLIBC
+                  Jim Blandy <jimb@codesourcery.com>
+
+
+Introduction
+
+Developers writing software for embedded systems often use a desktop
+or other similarly capable computer for development, but need to run
+tests on the embedded system, or perhaps on a simulator.  When
+configured for cross-compilation, the stock GNU C library simply
+disables running tests altogether: the command 'make tests' builds
+test programs, but does not run them.  GLIBC, however, provides
+facilities for compiling tests and generating data files on the build
+system, but running the test programs themselves on a remote system or
+simulator.
+
+
+Test environment requirements
+
+The test environment must meet certain conditions for GLIBC's
+cross-testing facilities to work:
+
+- Shared filesystems.  The 'build' system, on which you configure and
+  compile GLIBC, and the 'host' system, on which you intend to run
+  GLIBC, must share a filesystem containing the GLIBC build and
+  source trees.  Files must appear at the same paths on both systems.
+
+- Remote-shell like invocation.  There must be a way to run a program
+  on the host system from the build system, passing it properly quoted
+  command-line arguments, setting environment variables, and
+  inheriting the caller's standard input and output.
+
+
+Usage
+
+To use GLIBC's cross-testing support, provide values for the
+following Make variables when you invoke 'make':
+
+- cross-test-wrapper
+
+  This should be the name of the cross-testing wrapper command, along
+  with any arguments.
+
+- cross-localedef
+
+  This should be the name of a cross-capable localedef program, like
+  that included in the GLIBC 'localedef' module, along with any
+  arguments needed.
+
+These are each explained in detail below.
+
+
+The Cross-Testing Wrapper
+
+To run test programs reliably, the stock GNU C library takes care to
+ensure that test programs use the newly compiled dynamic linker and
+shared libraries, and never the host system's installed libraries.  To
+accomplish this, it runs the tests by explicitly invoking the dynamic
+linker from the build tree, passing it a list of build tree
+directories to search for shared libraries, followed by the name of
+the executable to run and its arguments.
+
+For example, where one might normally run a test program like this:
+
+    $ ./tst-foo arg1 arg2
+
+the GNU C library might run that program like this:
+
+    $ $objdir/elf/ld-linux.so.3 --library-path $objdir \
+      ./tst-foo arg1 arg2
+
+(where $objdir is the path to the top of the build tree, and the
+trailing backslash indicates a continuation of the command).  In other
+words, each test program invocation is 'wrapped up' inside an explicit
+invocation of the dynamic linker, which must itself execute the test
+program, having loaded shared libraries from the appropriate
+directories.
+
+To support cross-testing, GLIBC allows the developer to optionally
+set the 'cross-test-wrapper' Make variable to another wrapper command,
+to which it passes the entire dynamic linker invocation shown above as
+arguments.  For example, if the developer supplies a wrapper of
+'my-wrapper hostname', then GLIBC would run the test above as
+follows:
+
+    $ my-wrapper hostname \
+      $objdir/elf/ld-linux.so.3 --library-path $objdir \
+      ./tst-foo arg1 arg2
+
+The 'my-wrapper' command is responsible for executing the command
+given on the host system.
+
+Since tests are run in varying directories, the wrapper should either
+be in your command search path, or 'cross-test-wrapper' should give an
+absolute path for the wrapper.
+
+The wrapper must meet several requirements:
+
+- It must preserve the current directory.  As explained above, the
+  build directory tree must be visible on both the build and host
+  systems, at the same path.  The test wrapper must ensure that the
+  current directory it inherits is also inherited by the dynamic
+  linker (and thus the test program itself).
+
+- It must preserve environment variables' values.  Many GLIBC tests
+  set environment variables for test runs; in native testing, it
+  invokes programs like this:
+
+    $ GCONV_PATH=3D$objdir/iconvdata \
+      $objdir/elf/ld-linux.so.3 --library-path $objdir \
+      ./tst-foo arg1 arg2
+
+  With the cross-testing wrapper, that invocation becomes:
+
+    $ GCONV_PATH=3D$objdir/iconvdata \
+      my-wrapper hostname \
+      $objdir/elf/ld-linux.so.3 --library-path $objdir \
+      ./tst-foo arg1 arg2
+
+  Here, 'my-wrapper' must ensure that the value it sees for
+  'GCONV_PATH' will be seen by the dynamic linker, and thus 'tst-foo'
+  itself.  (The wrapper supplied with GLIBC simply preserves the
+  values of *all* enviroment variables, with a fixed set of
+  exceptions.)
+
+  If your wrapper is a shell script, take care to correctly propagate
+  environment variables whose values contain spaces and shell
+  metacharacters.
+
+- It must pass the command's arguments, unmodified.  The arguments
+  seen by the test program should be exactly those seen by the wrapper
+  (after whatever arguments are given to the wrapper itself).  The
+  GLIBC test framework performs all needed shell word splitting and
+  expansion (wildcard expansion, parameter substitution, and so on)
+  before invoking the wrapper; further expansion may break the tests.
+
+
+The 'cross-test-ssh.sh' script
+
+If you want to use 'ssh' (or something sufficiently similar) to run
+test programs on your host system, GLIBC includes a shell script,
+'scripts/cross-test-ssh.sh', which you can use as your wrapper
+command.  This script takes care of setting the test command's current
+directory, propagating environment variable values, and carrying
+command-line arguments, all across an 'ssh' connection.  You may even
+supply an alternative to 'ssh' on the command line, if needed.
+
+For more details, pass 'cross-test-ssh.sh' the '--help' option.
+
+
+The Cross-Compiling Locale Definition Command
+
+Some GLIBC tests rely on locales generated especially for the test
+process.  In a native configuration, these tests simply run the
+'localedef' command built by the normal GLIBC build process,
+'locale/localedef', to process and install their locales.  However, in
+a cross-compiling configuration, this 'localedef' is built for the
+host system, not the build system, and since it requires quite a bit
+of memory to run (we have seen it fail on systems with 64MiB of
+memory), it may not be practical to run it on the host system.
+
+If set, GLIBC uses the 'cross-localedef' Make variable as the command
+to run on the build system to process and install locales.  The
+localedef program built from the GLIBC 'localedef' module is
+suitable.
+
+The value of 'cross-localedef' may also include command-line arguments
+to be passed to the program; if you are using GLIBC's 'localedef',
+you may include endianness and 'uint32_t' alignment arguments here.
+
+
+Example
+
+In developing GLIBC's cross-testing facility, we invoked 'make' with
+the following script:
+
+    #!/bin/sh
+
+    srcdir=3D...
+    test_hostname=3D...
+    localedefdir=3D...
+    cross_gxx=3D...-g++
+
+    wrapper=3D"$srcdir/scripts/cross-test-ssh.sh $test_hostname"
+    localedef=3D"$localedefdir/localedef --little-endian --uint32-align=3D=
4"
+
+    make cross-test-wrapper=3D"$wrapper" \
+         cross-localedef=3D"$localedef" \
+         CXX=3D"$cross_gxx" \
+         "$@"
+
+
+Other Cross-Testing Concerns
+
+Here are notes on some other issues which you may encounter in running
+the GLIBC tests in a cross-compiling environment:
+
+- Some tests require a C++ cross-compiler; you should set the 'CXX'
+  Make variable to the name of an appropriate cross-compiler.
+
+- Some tests require access to libstdc++.so.6 and libgcc_s.so.1; we
+  simply place copies of these libraries in the top GLIBC build
+  directory.
diff --git a/meta/recipes-core/glibc/glibc_2.44.bb b/meta/recipes-core/glib=
c/glibc_2.44.bb
index d01bc8d9251..44e46eafbde 100644
--- a/meta/recipes-core/glibc/glibc_2.44.bb
+++ b/meta/recipes-core/glibc/glibc_2.44.bb
@@ -44,10 +44,11 @@ SRC_URI =3D  "${GLIBC_GIT_URI};branch=3D${SRCBRANCH};na=
me=3Dglibc \
            file://etc/ld.so.conf \
            file://generate-supported.mk \
            file://makedbs.sh \
+           file://GLIBC.cross-building;subdir=3D${BP} \
+           file://GLIBC.cross-testing;subdir=3D${BP} \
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
