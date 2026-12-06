Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5722.1796600037947729614
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 15:33:58 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=InUQaXvK;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=M1iJNfLl;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.148, mailfrom: paul@pbarker.dev)
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.stl.internal (Postfix) with ESMTP id 6D0B71D000E0
	for <openembedded-core@lists.openembedded.org>; Sun,  6 Dec 2026 18:33:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Sun, 06 Dec 2026 18:33:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796600037;
	 x=1796686437; bh=vxT7Tc4FHHQLxF5ujQ959CbfSEuwuQZWdy8o969vhBg=; b=
	InUQaXvKEickaVYpnNrFYzc7BeZNiaxXVGaRZi/3q2Vt8rWb0swHZNkqRMSBHoxv
	0JoZIUt4FuzWfhYWylQtDl0pKWiVEyRriKt5sRz7TKtO/aybIVYLMonJSwDasS2z
	mDIk4LJD50XzpQA1gIkg7XUiMIz3Mf2NJz1J1FnS2his2NXqRPJmjuFvc2YnX1iS
	ASUASpqHInfsEvVNZRUYC6k225dLYRfZIBew+3IBm+MqQBHYnSP9R9fTv5ajNGSV
	jFANShdzzvoH7B3w0Fdw0xXnk1X6gUCZGfHEim/LLUn73dpZQDy/tyo9bgRtG4EY
	4U7Tm2HfkMMxWp3CEZMlIg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796600037; x=
	1796686437; bh=vxT7Tc4FHHQLxF5ujQ959CbfSEuwuQZWdy8o969vhBg=; b=M
	1iJNfLlosd5uCUWvleEy4P874Er8Pka4VTTD/1tBFEPv16pthi6vPmoP1trcfTuO
	IumeqFJNDdwBJ0k3idbfY/2QlYB/8g1CIDVlXngy+sA+j2mgrwffsadaezvvkf9T
	nCy+27vvOwE87J/TYE8K3m9K7lEd72u6YmT8LyScdTwwP/7PscVPXc9WlMAPSteG
	ic80tl0fdZ1wvvjEc7y3hbsy5rZFetrUcvgFbbQasQ19A5gVqVF3ObJRRwWATXGG
	nIcI/x12nYiH9AgshpL1lgTHLKsRoJg3nEmqwjDxjax3C3D0PsT/xBhPKZgp/Wqb
	giXE9qyn4lu4F5oTwO0PQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796600037; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:l3Dam5Y8f4P9VZsXbbo64/Ux3N65WthOSunqCTxKr2RtRMh
	WnG1TiXhtL2RNmlyX2XDb2IpI3kKB8Z65n383EG4iGVHTRkj/W1teXI13gPFaTHf
	hwBlS+CkIOaNe/3xJWDeEKCeCANbmM4PTLz2A3NpGvNFY//NohYrYzyAP/yK7u6Y
	y4IUxW5a0LIHso1I4wd3EVZEv3BodYhNp/kdScaKhsCf8uHAR966sZwlW7JrIRLu
	Y5d4kvE3JR2xQgv9FSx5MLgtQD3SrDFzHsS6C6VLyR2zOq9Q665HxsArwBmXV+wF
	PV8aELMeP67JzUSYjBnZOSMFDGMveFVn3leM1Jg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:P6+Jsye387OQFQhZMKYyZz8NAKoTEJSu+h4sLOaYugs=:qaRRs/9BYNsyaYT6L9mDGbhY0LHubHGvBw4HRm4KRjQ=;
X-ME-Sender: <xms:5fAVazeRPB2rzxSE94MThk9GOz_y__ACebA8Zj9MGGLF44KW-rJZ3g>
    <xme:5fAVa_PdiEYI05Bjezze2l-SZEwip_7qmPYjZpsxEpKS3hdn8rqTs0PX5Dq_RyLd2
    TMJcyinBIStxyc8voo45dWxXptSchv3nZbZGjEq3h1g9qZmc5LuGE1q>
X-ME-Received: <xmr:5fAVa6LI-4nKkAQ_EmwLXaGM4p6V396j6zPF57c6DvD67cHvd7xktbxAiDZg_qnOvcdYRnBEn0C8T8lqDE_abh006_d6OW4WpONecQVR>
X-ME-Proxy-Cause: dmFkZTGNcVBRA3KhJfIftk+7n3JddznyOxNMmA7Io8KfzfXo6uCkIGX9yfSURI1S2pnzwD
    EhuVPv3NG9lVM/SYBg9BNlGRiTi5bmvuRrRqTuQNwXU0ZjXuw8vfQSa4+qRp2z6qARynC0
    CuWz9jLT04WKyuPu29XMAu/smf//lEaFgkqb+vTnrsbFojOv7JLCL6TTpriH/2P9Q/z6Oy
    t9/SyrDcJWFLa1LOsuwgwVjJuF+OgZEeFE+j1lmXWDWWUdGzSI4my3JVANMYGB3qMTb0+A
    SSiKwYjQkc/R4LAVL/GaC1uHouwmcrXvs+MGDuHFCreoXlmv0jYW2DIKgSIlubgr5Q5Ocu
    Jk0QOnJvweoHAct5bJU7Oam6P0SUtN6eeBE8/V55VeGTUWOkEJRUblCIsz/BXttz7UQS48
    aZ+k8PUoBMAEPiTX0NK6weQaj20M1vDvZkfi3Q3Sv/gHqOMdYEsTrZmVIxR04w6xKh38Zt
    yBkrc1GnEIToGkEkJkPXrsCfIc9vmz7ujEm8Be1jEZ/FKulgM+yxkwnaGrTZm8WvUrfxuY
    q3TDFHTLRupbrYZwcnfcV04GOwssydpouIMfk23hheRnIf8J80mIpboEXWWHvS3gyt17nD
    vc9kGFQSMKTfnMnN6RMxdu56mpKhjCGIy8M7EftnHacLEGei3RS1qZiEfC2Q
X-ME-Proxy: <xmx:5fAVawFCqI-jvwszJQbK544pQT824WTyVVgo2Q9q_5bzqhGt6nfKvw>
    <xmx:5fAVayR-o_Z1w4M3dWhzpcjmCu1Jxdkp_r8tMvVETISByQNcj1AyLg>
    <xmx:5fAVa8H4uAWKoE7zN0C-WvGRbLFdT8CFfW6d7v9ZhC2stMYsfFbbbw>
    <xmx:5fAVa-8CwCqLwV-JxlNM8tH18YzlmPof3ecykZwJX_qBvMwBN2E-8w>
    <xmx:5fAVa3Cop16q-cIITgSxLDbH-90znPirDXW-bCJ-kk2cvIkIuGRmmFy9>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:33:56 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Sun, 06 Dec 2026 23:32:38 +0000
Subject: [PATCH 04/15] cpio: fix symlink regression from CVE-2026-66484 fix
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-patch-fixes-v1-4-e0e89182e7ae@pbarker.dev>
References: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
In-Reply-To: <20261206-patch-fixes-v1-0-e0e89182e7ae@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796600030; l=8745;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=qaRRs/9BYNsyaYT6L9mDGbhY0LHubHGvBw4HRm4KRjQ=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGMAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEgAAAAgeqXCgIC5pAWUXNU00JM8qc/n2bwSGVkrb62Ew9JmxcEAAAAgHK/VaZx3uQYzvm
 53biXAgT8m8DMI/n4X3mm3E3fifm8=
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 23:34:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252147

CVE-2026-66484 in cpio was described as:

    A tar archive provided by an attacker, containing a hard-link entry
    whose linkname is set to an absolute path outside the extraction
    directory, can cause cpio to create a hard link to an existing file
    outside the intended extraction directory, breaking the expected
    guarantee of --no-absolute-filenames and allowing archive-controlled
    linkage to external files.

However, the initial upstream fix modified the targets of symlinks as
well as hard links which was not necessary. Extracting a symlink to
"/usr/lib/foo" would therefore produce a relative symlink to
"usr/lib/foo" instead.

Backport the upstream follow up, which restricts the sanitization to
hard link targets.

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 meta/recipes-extended/cpio/cpio_2.15.bb            |   1 +
 .../cpio/files/CVE-2026-66484-regression.patch     | 183 +++++++++++++++++++++
 2 files changed, 184 insertions(+)

diff --git a/meta/recipes-extended/cpio/cpio_2.15.bb b/meta/recipes-extended/cpio/cpio_2.15.bb
index f4a49b3cd943..27b37e620def 100644
--- a/meta/recipes-extended/cpio/cpio_2.15.bb
+++ b/meta/recipes-extended/cpio/cpio_2.15.bb
@@ -11,6 +11,7 @@ SRC_URI = "${GNU_MIRROR}/cpio/cpio-${PV}.tar.gz \
            file://test.sh \
            file://CVE-2026-66485.patch \
            file://CVE-2026-66484.patch \
+           file://CVE-2026-66484-regression.patch \
            file://CVE-2026-66486.patch \
            "
 
diff --git a/meta/recipes-extended/cpio/files/CVE-2026-66484-regression.patch b/meta/recipes-extended/cpio/files/CVE-2026-66484-regression.patch
new file mode 100644
index 000000000000..9ae8ebbd47c2
--- /dev/null
+++ b/meta/recipes-extended/cpio/files/CVE-2026-66484-regression.patch
@@ -0,0 +1,183 @@
+From b19a03e4c0752884c40a3fb58f61d61de8d5ab9e Mon Sep 17 00:00:00 2001
+From: Nexory <St4yl3r30@hotmail.de>
+Date: Mon, 10 Aug 2026 01:27:34 +0200
+Subject: [PATCH] tar: keep symbolic link targets intact under
+ --no-absolute-filenames
+
+Commit e2b9cbd applies cpio_safer_name_suffix in stash_tar_linkname,
+which read_in_tar_header calls for every type flag, SYMTYPE included.
+A symbolic link target is stored verbatim and resolved only when the
+link is followed, so stripping a leading slash or "../" from it makes
+the link point somewhere else.  This is what commit 376d663 reverted
+in copyin_link in 2023.
+
+* src/tar.c (stash_tar_linkname): New argument SYMLINK_TARGET.  Apply
+cpio_safer_name_suffix only when it is false.
+(read_in_tar_header): Update callers, passing true for SYMTYPE.
+* tests/symlink-tar-abs.at: New file.
+* tests/Makefile.am: Add new test case.
+* tests/testsuite.at: Likewise.
+
+CVE: CVE-2026-66484
+Upstream-Status: Backport [https://git.savannah.gnu.org/cgit/cpio.git/commit/?id=b19a03e4c0752884c40a3fb58f61d61de8d5ab9e]
+---
+ src/tar.c                | 21 ++++++++++------
+ tests/Makefile.am        |  3 ++-
+ tests/symlink-tar-abs.at | 54 ++++++++++++++++++++++++++++++++++++++++
+ tests/testsuite.at       |  3 +++
+ 4 files changed, 72 insertions(+), 9 deletions(-)
+ create mode 100644 tests/symlink-tar-abs.at
+
+diff --git a/src/tar.c b/src/tar.c
+index ed77c2dff3ac..7f0804bc8085 100644
+--- a/src/tar.c
++++ b/src/tar.c
+@@ -31,14 +31,19 @@
+ /* Stash the tar linkname in static storage.  */
+ 
+ static char *
+-stash_tar_linkname (char *linkname)
++stash_tar_linkname (char *linkname, bool symlink_target)
+ {
+   static char hold_tar_linkname[TARLINKNAMESIZE + 1];
+ 
+   strncpy (hold_tar_linkname, linkname, TARLINKNAMESIZE);
+   hold_tar_linkname[TARLINKNAMESIZE] = '\0';
+-  cpio_safer_name_suffix (hold_tar_linkname, true, !no_abs_paths_flag,
+-  			  false);
++  /* A hard link target names another member of the same archive, so it
++     is subject to --no-absolute-filenames.  A symbolic link target is
++     stored verbatim and resolved only when the link is followed;
++     rewriting it would silently make the link point elsewhere.  */
++  if (!symlink_target)
++    cpio_safer_name_suffix (hold_tar_linkname, true, !no_abs_paths_flag,
++			    false);
+   return hold_tar_linkname;
+ }
+ 
+@@ -357,7 +362,7 @@ read_in_tar_header (struct cpio_file_stat *file_hdr, int in_des)
+ 	     be broken, and for device files with multiple links it
+ 	     puts the name of the link into linkname, but leaves typeflag
+ 	     as CHRTYPE, BLKTYPE, FIFOTYPE, etc.  */
+-	  file_hdr->c_tar_linkname = stash_tar_linkname (tar_hdr->linkname);
++	  file_hdr->c_tar_linkname = stash_tar_linkname (tar_hdr->linkname, false);
+ 
+ 	  /* Does POSIX say that the filesize must be 0 for devices?  We
+ 	     assume so, but HPUX's POSIX tar sets it to be 1 which causes
+@@ -369,27 +374,27 @@ read_in_tar_header (struct cpio_file_stat *file_hdr, int in_des)
+ 	  break;
+ 	case BLKTYPE:
+ 	  file_hdr->c_mode |= CP_IFBLK;
+-	  file_hdr->c_tar_linkname = stash_tar_linkname (tar_hdr->linkname);
++	  file_hdr->c_tar_linkname = stash_tar_linkname (tar_hdr->linkname, false);
+ 	  file_hdr->c_filesize = 0;
+ 	  break;
+ #ifdef CP_IFIFO
+ 	case FIFOTYPE:
+ 	  file_hdr->c_mode |= CP_IFIFO;
+-	  file_hdr->c_tar_linkname = stash_tar_linkname (tar_hdr->linkname);
++	  file_hdr->c_tar_linkname = stash_tar_linkname (tar_hdr->linkname, false);
+ 	  file_hdr->c_filesize = 0;
+ 	  break;
+ #endif
+ 	case SYMTYPE:
+ #ifdef CP_IFLNK
+ 	  file_hdr->c_mode |= CP_IFLNK;
+-	  file_hdr->c_tar_linkname = stash_tar_linkname (tar_hdr->linkname);
++	  file_hdr->c_tar_linkname = stash_tar_linkname (tar_hdr->linkname, true);
+ 	  file_hdr->c_filesize = 0;
+ 	  break;
+ 	  /* Else fall through.  */
+ #endif
+ 	case LNKTYPE:
+ 	  file_hdr->c_mode |= CP_IFREG;
+-	  file_hdr->c_tar_linkname = stash_tar_linkname (tar_hdr->linkname);
++	  file_hdr->c_tar_linkname = stash_tar_linkname (tar_hdr->linkname, false);
+ 	  file_hdr->c_filesize = 0;
+ 	  break;
+ 
+diff --git a/tests/Makefile.am b/tests/Makefile.am
+index a2894a75ed7a..79861d0b58e5 100644
+--- a/tests/Makefile.am
++++ b/tests/Makefile.am
+@@ -59,7 +59,8 @@ TESTSUITE_AT = \
+  CVE-2015-1197.at\
+  CVE-2019-14866.at\
+  linktime.at\
+- linktime01.at
++ linktime01.at\
++ symlink-tar-abs.at
+ 
+ TESTSUITE = $(srcdir)/testsuite
+ 
+diff --git a/tests/symlink-tar-abs.at b/tests/symlink-tar-abs.at
+new file mode 100644
+index 000000000000..9d4f9a2d2154
+--- /dev/null
++++ b/tests/symlink-tar-abs.at
+@@ -0,0 +1,54 @@
++# Process this file with autom4te to create testsuite.  -*- Autotest -*-
++# Copyright (C) 2026 Free Software Foundation, Inc.
++#
++# This program is free software; you can redistribute it and/or modify
++# it under the terms of the GNU General Public License as published by
++# the Free Software Foundation; either version 3, or (at your option)
++# any later version.
++#
++# This program is distributed in the hope that it will be useful,
++# but WITHOUT ANY WARRANTY; without even the implied warranty of
++# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
++# GNU General Public License for more details.
++#
++# You should have received a copy of the GNU General Public License
++# along with this program.  If not, see <http://www.gnu.org/licenses/>.
++
++# --no-absolute-filenames must not rewrite symbolic link targets.  A
++# symlink target is stored verbatim and is resolved only when the link
++# is followed, so stripping a leading `/' or `../' from it silently
++# makes the link point somewhere else.  Hard link targets, which name
++# another member of the same archive, are still stripped.
++
++AT_SETUP([--no-absolute-filenames keeps symlink targets (tar format)])
++AT_KEYWORDS([symlink-tar-abs])
++
++AT_CHECK([
++file --help >/dev/null 2>&1 || AT_SKIP_TEST
++
++AT_DATA([filelist],
++[abslink
++dotdotlink
++])
++
++mkdir dir
++cd dir
++
++ln -s /absolute/file/name abslink
++ln -s ../relative/file/name dotdotlink
++cpio -o -H ustar < ../filelist > ../test.tar
++
++cd ..
++
++mkdir out
++cd out
++cpio -i --no-absolute-filenames < ../test.tar
++file -h abslink dotdotlink | sed -n 's/:.*symbolic link to/:/p'
++],
++[0],
++[abslink: /absolute/file/name
++dotdotlink: ../relative/file/name
++],
++[ignore])
++
++AT_CLEANUP
+diff --git a/tests/testsuite.at b/tests/testsuite.at
+index 40c82fc8b448..450052a5a86a 100644
+--- a/tests/testsuite.at
++++ b/tests/testsuite.at
+@@ -48,3 +48,6 @@ m4_include([CVE-2019-14866.at])
+ 
+ m4_include([linktime.at])
+ m4_include([linktime01.at])
++
++
++m4_include([symlink-tar-abs.at])

-- 
2.56.1

