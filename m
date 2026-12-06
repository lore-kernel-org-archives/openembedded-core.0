Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5723.1796600040046029618
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:34:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=P7lcFbLn;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=2t0dEv++;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.148, mailfrom: paul@pbarker.dev)
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 70BC31D00112
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:33:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sun, 06 Dec 2026 18:33:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600039;
	 x=1796686439; bh=YcQ1MjufQNFHauPDiyc/3XLiY4eJqrbUJpdMMrodj3g=; b=
	P7lcFbLnr6WDDRIwP34yRPjd2oFhLdgpqEHbPBJr8CoBoNClXH58FiouYggYiyzf
	ZRJ3GERfDGIP45+sE/9ZiW1L5id8cShYi2XzA7eBC7OCVvgHxnX8pMx/UM6ZDQU5
	X/wUnhDRFa8KgKL9QrdaW7zn92Y6s14x2p+03K8XRQU4EoUObOi7JntFdgK5opqC
	c1hxQEsexDf++8+XEFIFt038FQQFUZaJ+kr6/t2IudOJ2TY+H4sQP75s7e6Um0ae
	CuCo8Ynp11ewC1F4PHk1FJBc8ZIxTNfQhxpBNKBkKk1S5ttQTV+HALdFRH40KTs+
	HmNBzWOU+p5VciLJYbDSNQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600039; x=
	1796686439; bh=YcQ1MjufQNFHauPDiyc/3XLiY4eJqrbUJpdMMrodj3g=; b=2
	t0dEv++rip4nFejyELwzvhMy/CUDxkdZ8hjTKxUOmUvJjA+xrNKHAGxp7n1vTrSG
	kdHMPAvplA3TrVfmlJecbdIk74d1249GrN+ENaUHwz2TfQtc9DRA9XqrUkA2SnXt
	h3Sb3UIDE0naLgWW6xwqeOR7hgkwgrXR/OLrp55BFKLR1wOdFJpRwcbogkrcnQ0l
	ORCfl7zhPvmwFUz+XmxWp1QnSMqPAYkt3YpblNY681cZCvFxRO5V0vYlVHx3qGt8
	+QldKnf7wQP6gvQhjNcr5NUdmCbEfp+34DPrqdkBndKgHPUKfC4+k37qUIoCd/Yw
	YUs4XSKloCEsD9YJuS49A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600039; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:IIQPKNkelSv+IL8Pkplm44e9Pmg+g85lq5ek43uu2F8vIGD
	YcsjW8wPDhqHBwasCpU5HEE0epflGip629AgvbtQJRRCo/NT4AK9jNJ/XDm4wJpR
	61OMu8cxqL4vgYLyB0twNjQko37gmtjXtjQ/C65ESIUj02xbDHTOo3fv88w+ilQy
	vBxDK7uNDULHFEzdd9BRz5RsRNNlpoqo0uR1bpMhfZ4kgXphMJxR1zRVgedb3UHm
	egNo4xYCMLM5k1GkrobxIYQw71b/4Kl7jc0r8oJxmAEuMBkDGFUcL+upBqRkfc2w
	fJTJ3Q8x2f5BqkmKRwgwNrpPeQFgx2Jdps1moCw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:8zykjvV1QypuptwvcD7k+z8w2aQKLe39jsQ0LS+qOho=:HrFBXb4Sb7CSicjoiVD8E+2PobU1jSAETWWam4L+5hI=;
X-ME-Sender: <xms:5_AVa_IDfMFIY7n4mF9KIyN4MTntjXQ4GcYODVin5wSQZVIkzvPKZA>
    <xme:5_AVa5K5BCX7oThwKvjnHfKhmA5w2tFwDtIZqoRdHQMPkxQ0cQrnbwWWL60dkRA85
    XKLelHV9D-LGaFrt1WmpE-uOetclbSIRITZhbuyRmRzeonPYaKRito>
X-ME-Received: <xmr:5_AVa1UlneRlcSYa1ZgWTgpE2llbJMG8v1ZrpE3AVDmvfE6D8FKj3SvW6hFuCc_qi6oJRKYGeq8SJj9-2MPZGS55uiJ70ZGgKJyIPcQK>
X-ME-Proxy-Cause: dmFkZTGvuUw3LPU/Cacbx8ww5ycb/ev7whVTcypNiTMlajabWaxgexyGa2nJrQbjGni8lv
    mqMwhQCApzpGf3YPykKtq8GG3nDLgsTCupv4JZCdMWDoGPIbXj/M70R99gyOiI0ovkvb33
    ETABqMKwsj0oHmDY70zcHBX2+tTUMo+9ukqN93NN8cnOSyWpfU1Pfgwzh0g9HikX483O/R
    nlrHaIxnXj258lynFu6WiJq4OhVOsu2tvDEPRluGUahBCayr9NqH9pLxGzOwdQNToGF0/V
    /tpMfX9yT0gf4s4pAYiARU+I3gN6AsRqPNi8KDI/pEq5mM5ZxsZB5J/3U4F5yYnGWoAdGm
    cfOVp6DpUXQc0Iu9obXGKVi5l3f14/lVWTY0cZ7L925HvLmNwWEIEYWGhabybgRj8xkqaY
    t7q5HhGJ4utf+R44x2dao4pesMSrt0OGh26lJ9RL9IuQZqUX5XgBDHzIpkIOt4QHMBGxVc
    JG0q1/WyG2EeoLCDsFK8SHfV0Fq4QmXYAS9fsjRBa+uNg+BaWvvTMcQRG21+7lZy6/0RyO
    G/4uCu49fush87925MuDcgJmufEatsTmxVNovkjHCCBNshsSH+kmI8MV8O/2wT7g2rCblM
    EIjwOmUAhs9J5jxGWoHcaiq4QWZXDi7nle1v88WWvCFLf2VD8rmXzViyzbuQ
X-ME-Proxy: <xmx:5_AVaziMqc7x-WqJ-8Z0XuXdYirWOupDaRQ7kUyCgiM33u-ulhd2aQ>
    <xmx:5_AVa4-BkQ9U2FZHm8aUOu3y_7iGeI3p0Q3VSIpj-X-B9_QK0D5_Pw>
    <xmx:5_AVa1CPxmrIuAD2pQZZPNE2lu7vYHs7_AbNlzdNBhc4_p1NCYxBKw>
    <xmx:5_AVa9KXoTQF1AuZo8976uD33J_gX3KlguN-y4IljhTGjeR3URPecw>
    <xmx:5_AVa1u96h4miOvzZTpKkQsMMUbE0cL_t2m9XcE3sse8fhbnCXMwmHiZ>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:33:58 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:40 +0000
Subject: [PATCH 06/15] tar: fix archive compatibility regressions from
 CVE-2026-5704 fix
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261206-patch-fixes-v1-6-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600030; l=10496;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=HrFBXb4Sb7CSicjoiVD8E+2PobU1jSAETWWam4L+5hI=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAhAO8ASI3xJBGtQcbpmkZCxfwiTqpngTyl1jISDXgW40D+AAAAIEVo7t7NHCRmlx
 JuN3u5EGOUepKgBLiMxcjI0I4SK0o0
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:34:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252149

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
---
 .../tar/tar/CVE-2026-5704-regression_p2.patch      | 165 +++++++++++++++++++++
 .../tar/tar/CVE-2026-5704-regression_p3.patch      |  89 +++++++++++
 meta/recipes-extended/tar/tar_1.35.bb              |   2 +
 3 files changed, 256 insertions(+)

diff --git a/meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p2.patch b/meta/recipes-extended/tar/tar/CVE-2026-5704-regression_p2.patch
new file mode 100644
index 000000000000..24630442f96a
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
index 000000000000..c22785f00561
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
index a826c530869f..940cd8d41e05 100644
--- a/meta/recipes-extended/tar/tar_1.35.bb
+++ b/meta/recipes-extended/tar/tar_1.35.bb
@@ -15,6 +15,8 @@ SRC_URI = "${GNU_MIRROR}/tar/tar-${PV}.tar.xz \
            file://CVE-2026-5704-dependent_p2.patch \
            file://CVE-2026-5704.patch \
            file://CVE-2026-5704-regression.patch \
+           file://CVE-2026-5704-regression_p2.patch \
+           file://CVE-2026-5704-regression_p3.patch \
            file://0001-Avoid-acl_-prefix-for-functions.patch \
            "
 

-- 
2.56.1

