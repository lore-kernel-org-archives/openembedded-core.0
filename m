Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63128.1797898958616767004
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ViFHGOSq;
 spf=pass (domain: smile.fr, ip: 209.85.128.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so2581135e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898957; x=1798503757; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K+JVXoCkbnpCKayKraq1nJR26pz2XQ6Sj4QDRKgOybI=;
        b=ViFHGOSqpN2nA3Fn/EVP+WAf7Tqd5CE9JDO3C+GyK2F5Qx5N3l1PYMu+qD7ljxhDDL
         k7KVIN9VNYbjHbuhwDO77RdR72dCjYxpi+nPJkLX0nfdmqkMSTe2EL1oc7RoTUraEBGe
         290DSfKX5aihWhkC2aim65d6zKov3mcyHNf/9/rVmTOuo5pGap9fD62n0kzvjAJoe5zF
         5n3jdbIQSdrna0kdGfk3B6UjXyLBMr39oS1OOp8FW8UXrYNyP4/p7Q2LM5+RO7Vxj0sS
         U6lJpiqLsH9Cs43XXF59iWsArncuKYfr4BVqNg5gRxDNkOwWrw6CH/30ICgPRiCK5IIW
         oFZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898957; x=1798503757;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K+JVXoCkbnpCKayKraq1nJR26pz2XQ6Sj4QDRKgOybI=;
        b=KzoG+QvD6RCEJ9csCQe+ZQ/WTtNKFvASQLqPaqL/EEWAPSNAKVFtUkzz+6adtCSvTb
         oApyyOSRF3lq+4qLQhAgLm9V9iNeoZS/rCeI3MA2ijZS7JoD/0VcO8a8HzTeHMcxEgIC
         RQ8gPz39v9L0rheQZjGqe3XqYbgMCOFyekJ2219ByfstrGm6GrdrAERB/fSf1TGTPCAM
         NFkBP55+t9ZXfcniA1NAo5iXNTcoruweIc++bhmKwB5GGBHedLa5b79vsbUbOTeOUueg
         +3zIN0DP8bG6SE/pmSd3PPm/QrjpXB7mOx8S2g8EuHRMP5c5Xm0YiszIPLWhYk5afPk2
         l7Dw==
X-Gm-Message-State: AB4q+uFR7szGR21U6FZEd61By5RXcc9mNGydCDNqm54MVjjgm07LwLMC
	Qr5CCkknh/cLJUvtNf199YQF+opx91nwh1mTmDXN+5ky63UymLo9JJcD3xRiCK9sMqUdorHJ3lI
	k02dSblU=
X-Gm-Gg: AZFdTZeJ/dr+KN+p6pmEAWmDf+jlI3xOirW626UTBDuSy5MeQRFhlqasgEwtX7mH01Q
	ldNnx62SO7wwGjCxMPwocEEqfXGZDoKSVHp746K7Zfa6lyCEC6+S+hJoTktwC9VlY//L5siSZVq
	AIQRVj5AU6y/T8Ey8Yft9+QNC+zWhxYoX4cTCEnakJhJqZHlWaEnrHk8OQIf8mTvrYi8e+Q7CLg
	ituLobcV3DxY6DT6g/QVOT1NMMlKUru1BWnaBny1ggHl2g2kX/rePMaRNFeco1kFMjCWVSAuWDs
	2ryiYvv+n7fG/NdyC+227iJAsduRaSNMLK1FB+kodIW8YqmdFT4TgGYGgfA/+G3FOEwy6FbXsaP
	gEb/6wH3VCHjpn214pSbrZIm2s02MXC4V7GIHbaXIII9lLMoX6h6V3pqe60xsLFz0dD97+BlMQF
	gS6Rv7dpfBaDvyD4wEQcU/Q3gYEk2wNbgE3KfYuvfWjxkrhrqwk8osZMHjmu4z03vFix6eOJ3fG
	Tj1PxRhatIB1R8lLd23lB2YmzRNUVjXLA5ZCCVS1DFLAug1o9TLFAypbn5eoehmeeal0CFmF3+L
	9DV1MTKd5EDmsV2+WHuQZZLmSLoiiKU4nHpYLUlbHF0y4Tj0qIoI64NFR9c/o8uKqcCUiTwXsOX
	K0SfepCtbat4p9zSEHZqtAzQbOKNC5wgztHREaKUgW2OEwI5+/Io9O8+VTrXMdfGjgEGFf7k=
X-Received: by 2002:a05:600c:698e:b0:4bd:c0ee:2045 with SMTP id 5b1f17b1804b1-4bdcf8c7015mr6299865e9.34.1797898957064;
        Mon, 21 Dec 2026 16:22:37 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.36
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:36 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 21/34] tar: fix archive compatibility regressions from CVE-2026-5704 fix
Date: Tue, 22 Dec 2026 01:21:53 +0100
Message-ID: <28ed55453389fc20e44861dd5797802385bf83e3.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253526
Content-Type: text/plain; charset="utf-8"

From: Paul Barker <paul@pbarker.dev>

The CVE-2026-5704 fix made tar honour the size field of hard link and
directory entries. These should have sizes of zero, but some
non-conforming software programs/libraries create tarballs where these
sizes are non-zero. A hard link with a nonzero size makes tar fail with
"Unexpected EOF in archive", and a directory with a nonzero size makes
tar silently skip the following members while exiting with status 0.
Both were reported against the fix, e.g. for rpm2archive output and
VirtualBox extension packs. Backport the two upstream fixes, which treat
these sizes as zero.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 8bed4ca652cc3b36791510876687cf095c6c74fe)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../tar/tar/CVE-2026-5704-regression_p2.patch | 165 ++++++++++++++++++
 .../tar/tar/CVE-2026-5704-regression_p3.patch |  89 ++++++++++
 meta/recipes-extended/tar/tar_1.35.bb         |   2 +
 3 files changed, 256 insertions(+)
 create mode 100644 meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p2.patch
 create mode 100644 meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p3.patch

diff --git a/meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p2.patch b/meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p2.patch
new file mode 100644
index 00000000000..24630442f96
--- /dev/null
+++ b/meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p2.patch
@@ -0,0 +1,165 @@
+From 67981bbb1587803bb1e029393d2228492cef8c4f Mon Sep 17 00:00:00 2001
+From: Paul Eggert <eggert@cs.ucla.edu>
+Date: Sat, 20 Jun 2026 00:28:17 -0700
+Subject: [PATCH] tar: ignore nonzero sizes in hard links etc
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Problem reported by Antonio Teixeira.
+* src/list.c (read_header): When POSIX says a size field must
+be zero or does not represent a data count, treat it as zero.
+* tests/extrac32.at: Update to match new behavior.
+We now treat hard link sizes as zero even when the size fields are
+nonzero, and this means the “injected” file is treated as valid
+regardless of whether we list or extract.
+* tests/extrac34.at: New test.
+* tests/Makefile.am (TESTSUITE_AT), tests/testsuite.at: Add it.
+
+CVE: CVE-2026-5704
+Upstream-Status: Backport [https://git.savannah.gnu.org/cgit/tar.git/commit/?id=67981bbb1587803bb1e029393d2228492cef8c4f]
+
+Backport Changes:
+- Omit the NEWS update.
+- Adapt tests/Makefile.am and tests/testsuite.at context to the tar-1.35
+  test list carried by OE-Core; extrac33.at does not exist in 1.35.
+---
+ THANKS             |  1 +
+ src/list.c         | 16 ++++++++++++++++
+ tests/Makefile.am  |  1 +
+ tests/extrac32.at  |  2 ++
+ tests/extrac34.at  | 40 ++++++++++++++++++++++++++++++++++++++++
+ tests/testsuite.at |  1 +
+ 6 files changed, 61 insertions(+)
+ create mode 100644 tests/extrac34.at
+
+diff --git a/THANKS b/THANKS
+index 03fa49d5ac21..8a569eeb9c6c 100644
+--- a/THANKS
++++ b/THANKS
+@@ -39,6 +39,7 @@ Andrey A. Chernov	ache@astral.msk.su
+ Andy Gay		andy@rdl.co.uk
+ Anthony G. Basile	blueness@gentoo.org
+ Antonio Jose Coutinho	ajc@di.uminho.pt
++Antonio Teixeira	antonio.teixeira@suse.com
+ Ariel Faigon		ariel@engr.sgi.com
+ Arne Wichmann		aw@math.uni-sb.de
+ Arnold Robbins		arnold@gnu.org
+diff --git a/src/list.c b/src/list.c
+index c9623eb4157a..d4c749c81c98 100644
+--- a/src/list.c
++++ b/src/list.c
+@@ -547,6 +547,22 @@ read_header (union block **return_block, struct tar_stat_info *info,
+ 	  struct posix_header const *h = &header->header;
+ 	  char namebuf[sizeof h->prefix + 1 + NAME_FIELD_SIZE + 1];
+ 
++	  switch (h->typeflag)
++	    {
++	    /* For these file types, although POSIX does not specify the
++	       meaning of the size, it does say there should be no data,
++	       so treat the size as zero.  */
++	    case BLKTYPE: case CHRTYPE: case FIFOTYPE:
++
++	    /* For these file types, POSIX requires that the size be zero.
++	       Be generous and accept any size as zero, as some
++	       nonconforming programs generate nonzero size fields along
++	       with no data.  */
++	    case LNKTYPE: case SYMTYPE:
++
++	      info->stat.st_size = 0;
++	    }
++
+ 	  free (recent_long_name);
+ 
+ 	  if (next_long_name)
+diff --git a/tests/Makefile.am b/tests/Makefile.am
+index a75abdbe7710..4fe4c0823334 100644
+--- a/tests/Makefile.am
++++ b/tests/Makefile.am
+@@ -135,6 +135,7 @@ TESTSUITE_AT = \
+  extrac25.at\
+  extrac30.at\
+  extrac32.at\
++ extrac34.at\
+  filerem01.at\
+  filerem02.at\
+  grow.at\
+diff --git a/tests/extrac32.at b/tests/extrac32.at
+index 3829a483f2eb..45532dd91f68 100644
+--- a/tests/extrac32.at
++++ b/tests/extrac32.at
+@@ -37,11 +37,13 @@ cp archive.tar /tmp
+ AT_CHECK([tar tf archive.tar],
+ [0],
+ [carrier_entry
++injected.txt
+ marker.txt
+ ])
+ AT_CHECK([tar xvf archive.tar],
+ [0],
+ [carrier_entry
++injected.txt
+ marker.txt
+ ])
+ AT_CLEANUP
+diff --git a/tests/extrac34.at b/tests/extrac34.at
+new file mode 100644
+index 000000000000..1cedb4635c93
+--- /dev/null
++++ b/tests/extrac34.at
+@@ -0,0 +1,40 @@
++# Check hard link with nonzero size field in tarball. -*- Autotest -*-
++
++# Copyright 2026 Free Software Foundation, Inc.
++
++# This file is part of GNU tar.
++
++# GNU tar is free software; you can redistribute it and/or modify
++# it under the terms of the GNU General Public License as published by
++# the Free Software Foundation; either version 3 of the License, or
++# (at your option) any later version.
++
++# GNU tar is distributed in the hope that it will be useful,
++# but WITHOUT ANY WARRANTY; without even the implied warranty of
++# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
++# GNU General Public License for more details.
++
++# You should have received a copy of the GNU General Public License
++# along with this program.  If not, see <http://www.gnu.org/licenses/>.
++
++# Check extracting from a nonconforming tarball that has
++# a hard link with nonzero size.
++
++AT_SETUP([hard link with a nonzero size field])
++AT_KEYWORDS([extract extrac34 hard link])
++AT_DATA([archive.in],
++[/Td6WFoAAATm1rRGBMBwgFAhARwAAAAAAAAAAAbKrCjgJ/8AaF0AMIAzUBhoiawFdYeRen4lxlj0
++QWRLpUM+28ArRsXVY5bGv4H5kijsqiJ4Z9YIVhZd01+IppF+AkltS60aB8fuUW35Tp/3XzUx9Mq2
++4ypJFzvcgHXsSIvc9L+mmTDuHzhvJQ/oe7ya8QAASbOfD7CgZcIAAYwBgFAAAEWxohaxxGf7AgAA
++AAAEWVo=
++])
++AT_CHECK([base64 --help >/dev/null 2>&1 || AT_SKIP_TEST
++xz --help >/dev/null 2>&1 || AT_SKIP_TEST
++base64 -d < archive.in | xz -c -d > archive.tar
++])
++AT_CHECK([mkdir dir
++])
++AT_CHECK([tar -C dir -xf archive.tar || exit 1
++cmp dir/a dir/b
++])
++AT_CLEANUP
+diff --git a/tests/testsuite.at b/tests/testsuite.at
+index cd3d6c0203da..ff21c900c148 100644
+--- a/tests/testsuite.at
++++ b/tests/testsuite.at
+@@ -351,6 +351,7 @@ m4_include([extrac24.at])
+ m4_include([extrac25.at])
+ m4_include([extrac32.at])
+ m4_include([extrac30.at])
++m4_include([extrac34.at])
+ 
+ m4_include([backup01.at])
+ 
+-- 
+2.56.1
+
diff --git a/meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p3.patch b/meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p3.patch
new file mode 100644
index 00000000000..c22785f0056
--- /dev/null
+++ b/meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p3.patch
@@ -0,0 +1,89 @@
+From 19a3a73e8c48bd3c59cbea9b5ed6780fc6836c6d Mon Sep 17 00:00:00 2001
+From: Sergey Poznyakoff <gray@gnu.org>
+Date: Thu, 23 Jul 2026 10:42:56 +0300
+Subject: [PATCH] Assume directory members have size=0.
+
+Since commit b8d8a61b, tar started honoring size field in headers
+of the directory archive members when listing and extracting. That
+doesn't seem right: although GNU tar always stores 0 for such members,
+there are other tar implementation that don't. As a result, GNU tar
+skips the actual directory contents when listing or extracting archives
+created by such implementations.
+
+This commit fixes that by assuming that size is 0 for directory archive
+members.
+
+* src/list.c (member_is_dir): Restore function.
+(skim_member): Don't apply skim_file to directory members.
+* tests/skipdir.at: Fix expectations.
+
+CVE: CVE-2026-5704
+Upstream-Status: Backport [https://git.savannah.gnu.org/cgit/tar.git/commit/?id=19a3a73e8c48bd3c59cbea9b5ed6780fc6836c6d]
+---
+ src/list.c       | 21 ++++++++++++++++++++-
+ tests/skipdir.at |  6 +++++-
+ 2 files changed, 25 insertions(+), 2 deletions(-)
+
+diff --git a/src/list.c b/src/list.c
+index d4c749c81c98..7d7cde5a3069 100644
+--- a/src/list.c
++++ b/src/list.c
+@@ -1456,6 +1456,24 @@ skip_member (void)
+   skim_member (false);
+ }
+ 
++static bool
++member_is_dir (struct tar_stat_info *info, char typeflag)
++{
++  switch (typeflag)
++    {
++    case AREGTYPE:
++    case REGTYPE:
++    case CONTTYPE:
++      return info->had_trailing_slash;
++
++    case DIRTYPE:
++      return true;
++
++    default:
++      return false;
++    }
++}
++
+ /* Skip the current member in the archive.
+    If MUST_COPY, always copy instead of skipping.  */
+ void
+@@ -1469,7 +1487,8 @@ skim_member (bool must_copy)
+ 
+       if (current_stat_info.is_sparse)
+ 	sparse_skim_file (&current_stat_info, must_copy);
+-      else
++      else if (!member_is_dir (&current_stat_info,
++			       current_header->header.typeflag))
+ 	skim_file (current_stat_info.stat.st_size, must_copy);
+ 
+       mv_end ();
+diff --git a/tests/skipdir.at b/tests/skipdir.at
+index a58a20fd489d..7106ee749e00 100644
+--- a/tests/skipdir.at
++++ b/tests/skipdir.at
+@@ -42,11 +42,15 @@ base64 -d < archive.in | xz -c -d > archive.tar
+ AT_CHECK([tar tf archive.tar],
+ [0],
+ [owo1/
++owo2/
+ ])
+ AT_CHECK([tar vxf archive.tar],
+ [0],
+ [owo1/
++owo2/
+ ])
+ AT_CHECK([tar -xvf archive.tar --exclude owo1],
+-[0])
++[0],
++[owo2/
++])
+ AT_CLEANUP
+-- 
+2.56.1
+
diff --git a/meta/recipes-extended/tar/tar_1.35.bb b/meta/recipes-extended/tar/tar_1.35.bb
index eb71863231a..d229d4ef80b 100644
--- a/meta/recipes-extended/tar/tar_1.35.bb
+++ b/meta/recipes-extended/tar/tar_1.35.bb
@@ -15,6 +15,8 @@ SRC_URI = "${GNU_MIRROR}/tar/tar-${PV}.tar.bz2 \
            file://CVE-2026-5704-dependent_p2.patch \
            file://CVE-2026-5704.patch \
            file://CVE-2026-5704-regression.patch \
+           file://CVE-2026-5704-regression_p2.patch \
+           file://CVE-2026-5704-regression_p3.patch \
            file://0001-Avoid-acl_-prefix-for-functions.patch \
            "
 
