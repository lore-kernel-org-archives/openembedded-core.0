Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62576.1797898957700773979
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=hCylOLrN;
 spf=pass (domain: smile.fr, ip: 209.85.128.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so2260835e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898956; x=1798503756; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=txMnXMbwct8xx8f/WXZSmXDUydi3ofG01dUdI1U4yLo=;
        b=hCylOLrNFmEiRAQdvs9yJVsxxOzVHsLkbn1LasqLOZ+mWovnHoARt24bMyR7m5xl3o
         FsAQaE5za1Qw+jDxyvVy9eZ36t0zb+CgsMU2bbzCozD2A/ZV6qE3cdqqTuZrIbDbzkgp
         y1z36NmChn0QOzVZzZC4jkRqXkdIx0BoNdxDqBbA81fVeaVPQ+JYtBarpn8aXz57F2EQ
         6P2c87fvHSjDC8A2vS/DmhJx+nEsDoDAXMUmPaf6J2SiSBKZdNXvuuXkjzYBPIXglVRj
         fwtDFtnTX9QgrPxUzt17M/nd4db8zl+7YeSRdDT3b78ZGoMtW9FNrqEXwYtMR+QWI4Tk
         svpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898956; x=1798503756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=txMnXMbwct8xx8f/WXZSmXDUydi3ofG01dUdI1U4yLo=;
        b=PvKnSCvVaqWY51jHiAyK2cuU1wfumnQ1uIjX68FWO1+7Go/zpJWvvNTY25AbQtLPll
         0nduEZ5xPnY+aAsBJDdPEbLu1TAVyJK17vqU5wSBq9vYcoXoMFWtXj5lY5BdbvF6fgaj
         Al8oCb1GZtN5YoJYAmNfI/+8aHl3kQlhkBrLLd4Z08LDNN5Yl2CXuyCwJXsKHxjmNHP3
         eOWnOmt3Zu1UndReySnsKuMJD7g8U8SKOfk1ubj9vRu9GpJGLMbloisk8eFNJABk+yN8
         WGo/2tjsR9IoEVnzhZAny5n7eUM0z/8b04RRaQ5mPf4WqhkglCBZzu7DPPRtZWSQ2HbO
         ITMA==
X-Gm-Message-State: AB4q+uHtcsWC6gIPvLJc5MNIy86HtrNAVwdYPTPIcPbbVheAtm+JKQP+
	clpcBpLrgwU53SfKjCMjqVEvpIxbAvKEJ634G3HksOUtnLssWRayJJmTlP20y52ytuaSO0LPOSp
	cFMr9VOE=
X-Gm-Gg: AZFdTZf+rssN92RVJJS+aZdWqtEgKyMI75UHErm36dvNO0Hc8Cbl3dgp8maIsWJok2A
	FEe57drvMtYPqp8s9nsfNdesQ3IKGb4OqaYPke2TF/HGkVWE60KrHAZ4yXHkmhVfbXF0aJmEpcc
	hvm+jkK5pVJPba9GzesOzNReuBTYKHWu/u2xlAm+p/fQiq6hKFeMQoq4U+LmymFSW1ZSasIeyx1
	w3bMocAQ4AkGc1i6MfcQOGiqRUruDLFYEk1nPCOQoy9qlkqTpq80VeWwNXM/JrzmHU298m+L7uu
	LK4qLSfHpGvsCNeRmDGQO+PIL0qDz7xx8Z+ClJli5dQz754atUznnxrn0z493u68EDmU2Gzo6uO
	wp5mmqdnnMOgjWmWllYXbJaZwAOCxwpLdOTN4OX8EoENqaMVpDxbTYoYDkiyDFteE/HU5d2IIc4
	588cPCKjy5O9QgI03rJv4/TMVfFdnFO9xTCEEaLyKQG4RaYzZBlIv9MMk1Y0HvII3cBSgFIt7m/
	nX1ef4yNdSXwdqROpVJL2RPYYIVHMihEgkFZb2j75ovEOHCdjwr0oeXVLfjwQJUgL8mbSG3cOND
	kY2P5gf07fOwRMYEYgo0VruXFYJf5h1p/xBlDneRYH/thfaiavW8/VHQCx4M8hka3HqilloAII1
	myEx+IQit7TB7mSgR6aGWkc3kIrHN+Mkejchc8boYYuy8d+6LhRRJB/jZYuKsdZznnFkn1B8=
X-Received: by 2002:a05:600c:8b74:b0:4bd:b730:83ab with SMTP id 5b1f17b1804b1-4bdcf8916bfmr6435825e9.5.1797898956138;
        Mon, 21 Dec 2026 16:22:36 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.35
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:35 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 19/34] cpio: fix symlink regression from CVE-2026-66484 fix
Date: Tue, 22 Dec 2026 01:21:51 +0100
Message-ID: <021bb234dc31ec603e50c5c63355b695a7198bea.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253524
Content-Type: text/plain; charset="utf-8"

From: Paul Barker <paul@pbarker.dev>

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
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 4c44b11f25b90ac196e201796c0cb6a27fe0ae65)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-extended/cpio/cpio_2.15.bb       |   1 +
 .../files/CVE-2026-66484-regression.patch     | 183 ++++++++++++++++++
 2 files changed, 184 insertions(+)
 create mode 100644 meta/recipes-extended/cpio/files/CVE-2026-66484-regression.patch

diff --git a/meta/recipes-extended/cpio/cpio_2.15.bb b/meta/recipes-extended/cpio/cpio_2.15.bb
index f4a49b3cd94..27b37e620de 100644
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
index 00000000000..9ae8ebbd47c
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
