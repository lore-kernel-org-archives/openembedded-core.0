Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5359.1797404085554091673
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=MuebgxJR;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=vsyN1Pmj;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a27da1ca76-6d0628cb-3ddf-4b86-a26f-118f0ab6d292-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404085;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=uaU/2/E3D55mKhMYOoVEKHAR1hn6uGmf8YpEeWmvB8c=;
	b=MuebgxJR2U91LACJe5zVQtSqX+Y5XFXbI9qNq5c6gsmoO/TD07zMHUQmc0mMIRpa
	zC2eEgjLjQNwecMft3eeRsRtz1p+5GYwIdGIGcCcN82KUiNKIiq3dKFIFkslre8PI4o
	Hh/jtBhTpurqyVa3nQfQ1pt9TDtHsUYbwDKGrvGY=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404085;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=uaU/2/E3D55mKhMYOoVEKHAR1hn6uGmf8YpEeWmvB8c=;
	b=vsyN1PmjDXZD8Nnn3LFY09KRScTYiHE1PhEN0ukhQUDDykYj5lqqQW5cq+1yvPq5
	dkSJXZ7jlBSn+IRlqDk9YBjSs59DpBZgbNklX90fNbcET47dJsb/ac0F/+FVoDocJXo
	pQkwxZJ57aKPVBKPYSjHgrXCYIcCkO7AeAM04RS0=
Content-Type: multipart/mixed; boundary="===============8703908170274732451=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libgit2: upgrading to 1.9.8 SUCCEEDED
Message-ID: <010101a27da1ca76-6d0628cb-3ddf-4b86-a26f-118f0ab6d292-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:44 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253059

--===============8703908170274732451==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libgit2* to *1.9.8* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libgit2-upgrade-1.9.7-1.9.8.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From 8bc10c502988b11fbdbb40894d25880f4125867a Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 06:44:11 +0000
Subject: [PATCH] libgit2: upgrade 1.9.7 -> 1.9.8

v1.9.8
------

This is a security release with several changes.

  A crafted tree with a symlink and a directory of the same name could
  cause checkout to write or remove files through the symlink. libgit2
  now rejects duplicate tree entry names and doesn't follow symlinks
  in the leading path of files it writes or removes.

  - GHSA-9346-3g96-rxw8 (reported by @HughLewis20)
  - GHSA-7jgv-6j49-7xhr (reported by @euriconicacio)

  Applying a crafted patch to the working directory could follow a
  symlink in the leading path and write outside the working directory.
  libgit2 now refuses to apply patches through symlinks.

  - GHSA-mg45-xxh9-48x3 - reported by @CuB3y0nd
  - GHSA-v33w-7x44-624p - reported by Michael Kim (@seslo82)
  - GHSA-9v9r-jc77-4qjm - reported by @Sissy0022 and @jalal-82

  During merge operations, if the conflict filename suffix included
  path separators, files could be written outside the working
  directory. Labels are now flattened similarly to git.

  - GHSA-7pgc-27cg-m868 - reported by @izzysec

  The paths of conflict entries were written without the usual path
  checks, so a crafted tree could write into .git or outside the
  working directory.

  - GHSA-45q8-xj86-49x5 - reported by @alepacheco
  - GHSA-3cr3-9gx4-948m - reported by @4n86rakam1

  On case-insensitive filesystems, checkout's directory cache was not
  invalidated when a directory was replaced by a symlink. A crafted
  repository could then write through the symlink, for example over
  .git/config.

  - GHSA-cfj8-gwwr-ghw4 - @kitknox
  - GHSA-fhx3-hc36-hr6m - Zachariah Mithani (AploSec)

  A tree entry name containing a path separator could cause checkout
  to write through a symlinked parent directory. Checkout no longer
  follows symlinks in the leading path.

  - GHSA-vvqg-227f-7j3w - reported by @thomas-chauchefoin-tob

  Merge directory/file conflict detection only compared adjacent
  entries, so a conflict file could be written through a symlink that
  was kept.

  - GHSA-983m-x2hp-5mfj - reported by Zachariah Mithani (AploSec)

  Recursive directory removal during a forced checkout could descend
  through an intermediate symlink and remove files outside the working
  directory.

  - GHSA-j8hq-x7pm-v8fm - reported by @booxter
  - GHSA-2g7x-qmw2-g6cg - reported by @IanHollow

  Percent-encoded control characters in a URL's host or userinfo were
  decoded and written into HTTP proxy CONNECT requests. URLs with
  control characters are now rejected.

  - GHSA-crh9-r6x9-3h4c - reported by zx (Jace) (@manus-use)

  A patch whose hunk lines contain NUL bytes could make the parser
  read past the end of a heap allocation, and leak heap memory into
  the rendered diff.

  - GHSA-7h23-68g7-c2v6 - reported by Calif.io, in collaboration with
  Anthropic.

  The function didn't enforce the requested object type, so callers
  could treat (for example) a blob as a tree.

  - GHSA-6vm9-x3m6-rcc4 - reported by @msuozzo

  The maximum object size added for CVE-2026-53585 was only enforced
  for delta objects. A malicious remote could send a small pack
  declaring a huge base object and exhaust memory.

  - GHSA-gm46-mpxf-7mwp - reported by @g4lb
  - GHSA-w8x5-64wh-978m - reported by @zachmga
  - GHSA-wx5v-vg48-m2x3 - reported by @Hebing123

  Applying a parsed diff changes it, so a second apply read one byte
  before a heap buffer.

  - GHSA-5qqv-mgjh-3qc7 - reported by @alepacheco

  The commit-graph checksum field was sized for SHA-1, so loading a
  commit-graph in a SHA-256 repository overflowed a heap buffer.

  - GHSA-938v-4265-7754 - reported by @smaeljaish771.
  - GHSA-cf8m-p6xf-7c8v - reported by @btarr-vc

  A SHA-1 object ID could reach the SHA-256 loose object backend (and
  vice versa) when a remote advertises a different object format. The
  ODB now rejects object IDs of the wrong type, and push checks the
  remote's object format.

  - GHSA-cwpg-43gc-2778 - reported by @smaeljaish771.

In addition, changes have been ported from the main branch to update
CI builds.
---
 ...1-cmake-mark-system-libraries-are-private-link-librari.patch | 2 +-
 .../libgit2/{libgit2_1.9.7.bb => libgit2_1.9.8.bb}              | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-support/libgit2/{libgit2_1.9.7.bb => libgit2_1.9.8.bb} (93%)

diff --git a/meta/recipes-support/libgit2/files/0001-cmake-mark-system-libraries-are-private-link-librari.patch b/meta/recipes-support/libgit2/files/0001-cmake-mark-system-libraries-are-private-link-librari.patch
index 93f1f3a870..8e77699031 100644
--- a/meta/recipes-support/libgit2/files/0001-cmake-mark-system-libraries-are-private-link-librari.patch
+++ b/meta/recipes-support/libgit2/files/0001-cmake-mark-system-libraries-are-private-link-librari.patch
@@ -1,4 +1,4 @@
-From 41048806aec8a4b71f3ccf11fdedbec88080a675 Mon Sep 17 00:00:00 2001
+From c562287045532676d643ff920713699434f06ff4 Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@arm.com>
 Date: Thu, 23 Jul 2026 17:35:23 +0100
 Subject: [PATCH] cmake: mark system libraries are private link libraries
diff --git a/meta/recipes-support/libgit2/libgit2_1.9.7.bb b/meta/recipes-support/libgit2/libgit2_1.9.8.bb
similarity index 93%
rename from meta/recipes-support/libgit2/libgit2_1.9.7.bb
rename to meta/recipes-support/libgit2/libgit2_1.9.8.bb
index 2de3503aac..d0615962cc 100644
--- a/meta/recipes-support/libgit2/libgit2_1.9.7.bb
+++ b/meta/recipes-support/libgit2/libgit2_1.9.8.bb
@@ -8,7 +8,7 @@ DEPENDS = "curl openssl zlib libssh2 libgcrypt libpcre2"
 SRC_URI = "git://github.com/libgit2/libgit2.git;branch=maint/v1.9;protocol=https;tag=v${PV} \
            file://0001-cmake-mark-system-libraries-are-private-link-librari.patch"
 
-SRCREV = "49e408b3208bc3093757a1c2db938d3590f3f412"
+SRCREV = "22ebbe6b04048de51b74d4735de48503f9f3a7b6"
 
 inherit cmake
 
-- 
2.47.1


--===============8703908170274732451==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libgit2: PKGV changed from 1.9.7 [default] to 1.9.8 [default]
packages/x86-64-v3-poky-linux/libgit2: PV changed from "1.9.7" to "1.9.8"
packages/x86-64-v3-poky-linux/libgit2: SRC_URI changed from "git://github.com/libgit2/libgit2.git;branch=maint/v1.9;protocol=https;tag=v1.9.7 file://0001-cmake-mark-system-libraries-are-private-link-librari.patch" to "git://github.com/libgit2/libgit2.git;branch=maint/v1.9;protocol=https;tag=v1.9.8 file://0001-cmake-mark-system-libraries-are-private-link-librari.patch"
packages/x86-64-v3-poky-linux/libgit2/libgit2-dbg: PKGV changed from 1.9.7 [default] to 1.9.8 [default]
packages/x86-64-v3-poky-linux/libgit2/libgit2-dbg: PV changed from "1.9.7" to "1.9.8"
packages/x86-64-v3-poky-linux/libgit2/libgit2-dbg: FILELIST: removed "/usr/lib/.debug/libgit2.so.1.9.7", added "/usr/lib/.debug/libgit2.so.1.9.8"
packages/x86-64-v3-poky-linux/libgit2/libgit2-dbg: PKGSIZE changed from 11575216 to 11707736 (+1%)
packages/x86-64-v3-poky-linux/libgit2/libgit2-dev: PKGV changed from 1.9.7 [default] to 1.9.8 [default]
packages/x86-64-v3-poky-linux/libgit2/libgit2-dev: PV changed from "1.9.7" to "1.9.8"
packages/x86-64-v3-poky-linux/libgit2/libgit2-doc: PKGV changed from 1.9.7 [default] to 1.9.8 [default]
packages/x86-64-v3-poky-linux/libgit2/libgit2-doc: PV changed from "1.9.7" to "1.9.8"
packages/x86-64-v3-poky-linux/libgit2/libgit2-locale: PKGV changed from 1.9.7 [default] to 1.9.8 [default]
packages/x86-64-v3-poky-linux/libgit2/libgit2-locale: PV changed from "1.9.7" to "1.9.8"
packages/x86-64-v3-poky-linux/libgit2/libgit2-src: PKGV changed from 1.9.7 [default] to 1.9.8 [default]
packages/x86-64-v3-poky-linux/libgit2/libgit2-src: PV changed from "1.9.7" to "1.9.8"
packages/x86-64-v3-poky-linux/libgit2/libgit2-src: FILELIST: directory renamed /usr/src/debug/libgit2/1.9.7/src/util/allocators -> /usr/src/debug/libgit2/1.9.8/src/util/allocators, directory renamed /usr/src/debug/libgit2/1.9.7/src/util/hash/sha1dc -> /usr/src/debug/libgit2/1.9.8/src/util/hash/sha1dc, directory renamed /usr/src/debug/libgit2/1.9.7/src/libgit2/transports -> /usr/src/debug/libgit2/1.9.8/src/libgit2/transports, directory renamed /usr/src/debug/libgit2/1.9.7/deps/ntlmclient -> /usr/src/debug/libgit2/1.9.8/deps/ntlmclient, directory renamed /usr/src/debug/libgit2/1.9.7/src/libgit2 -> /usr/src/debug/libgit2/1.9.8/src/libgit2, directory renamed /usr/src/debug/libgit2/1.9.7/src/util/unix -> /usr/src/debug/libgit2/1.9.8/src/util/unix, directory renamed /usr/src/debug/libgit2/1.9.7/include/git2/sys -> /usr/src/debug/libgit2/1.9.8/include/git2/sys, directory renamed /usr/src/debug/libgit2/1.9.7/deps/xdiff -> /usr/src/debug/libgit2/1.9.8/deps/xdiff, directory renamed /usr/src/de
 bug/libgit2/1.9.7/src/cli -> /usr/src/debug/libgit2/1.9.8/src/cli, directory renamed /usr/src/debug/libgit2/1.9.7/deps/llhttp -> /usr/src/debug/libgit2/1.9.8/deps/llhttp, directory renamed /usr/src/debug/libgit2/1.9.7/src/cli/unix -> /usr/src/debug/libgit2/1.9.8/src/cli/unix, directory renamed /usr/src/debug/libgit2/1.9.7/src/util/hash -> /usr/src/debug/libgit2/1.9.8/src/util/hash, directory renamed /usr/src/debug/libgit2/1.9.7/src/libgit2/streams -> /usr/src/debug/libgit2/1.9.8/src/libgit2/streams, directory renamed /usr/src/debug/libgit2/1.9.7/include/git2 -> /usr/src/debug/libgit2/1.9.8/include/git2, removed "/usr/src/debug/libgit2/1.9.7/src/util/alloc.h /usr/src/debug/libgit2/1.9.7/src/util/strlist.c /usr/src/debug/libgit2/1.9.7/src/util/regexp.c /usr/src/debug/libgit2/1.9.7/src/util/errors.h /usr/src/debug/libgit2/1.9.7/src/util/vector.c /usr/src/debug/libgit2/1.9.7/src/util/alloc.c /usr/src/debug/libgit2/1.9.7/src/util/vector.h /usr/src/debug/libgit2/1.9.7/src/util/errors.c /u
 sr/src/debug/libgit2/1.9.7/src/util/regexp.h /usr/src/debug/libgit2/1.9.7/src/util/strlist.h /usr/src/debug/libgit2/1.9.7/src/util/git2_util.h /usr/src/debug/libgit2/1.9.7/src/util/hashmap.h /usr/src/debug/libgit2/1.9.7/src/util/filebuf.h /usr/src/debug/libgit2/1.9.7/src/util/pool.h /usr/src/debug/libgit2/1.9.7/src/util/process.h /usr/src/debug/libgit2/1.9.7/src/util/utf8.h /usr/src/debug/libgit2/1.9.7/src/util/util.c /usr/src/debug/libgit2/1.9.7/src/util/utf8.c /usr/src/debug/libgit2/1.9.7/src/util/filebuf.c /usr/src/debug/libgit2/1.9.7/src/util/pool.c /usr/src/debug/libgit2/1.9.7/src/util/util.h /usr/src/debug/libgit2/1.9.7/src/util/tsort.c /usr/src/debug/libgit2/1.9.7/src/util/hash.h /usr/src/debug/libgit2/1.9.7/src/util/wildmatch.h /usr/src/debug/libgit2/1.9.7/src/util/rand.h /usr/src/debug/libgit2/1.9.7/src/util/fs_path.h /usr/src/debug/libgit2/1.9.7/src/util/wildmatch.c /usr/src/debug/libgit2/1.9.7/src/util/hash.c /usr/src/debug/libgit2/1.9.7/src/util/fs_path.c /usr/src/debug/
 libgit2/1.9.7/src/util/rand.c /usr/src/debug/libgit2/1.9.7/src/util/bitvec.h /usr/src/debug/libgit2/1.9.7/src/util/map.h /usr/src/debug/libgit2/1.9.7/src/util/pqueue.h /usr/src/debug/libgit2/1.9.7/src/util/net.h /usr/src/debug/libgit2/1.9.7/src/util/zstream.c /usr/src/debug/libgit2/1.9.7/src/util/pqueue.c /usr/src/debug/libgit2/1.9.7/src/util/array.h /usr/src/debug/libgit2/1.9.7/src/util/zstream.h /usr/src/debug/libgit2/1.9.7/src/util/net.c /usr/src/debug/libgit2/1.9.7/src/util/thread.c /usr/src/debug/libgit2/1.9.7/src/util/sortedcache.c /usr/src/debug/libgit2/1.9.7/src/util/str.h /usr/src/debug/libgit2/1.9.7/src/util/integer.h /usr/src/debug/libgit2/1.9.7/src/util/sortedcache.h /usr/src/debug/libgit2/1.9.7/src/util/str.c /usr/src/debug/libgit2/1.9.7/src/util/thread.h /usr/src/debug/libgit2/1.9.7/src/util/date.c /usr/src/debug/libgit2/1.9.7/src/util/runtime.c /usr/src/debug/libgit2/1.9.7/src/util/hashmap_str.h /usr/src/debug/libgit2/1.9.7/src/util/futils.c /usr/src/debug/libgit2/1.9
 .7/src/util/posix.h /usr/src/debug/libgit2/1.9.7/src/util/date.h /usr/src/debug/libgit2/1.9.7/src/util/runtime.h /usr/src/debug/libgit2/1.9.7/src/util/futils.h /usr/src/debug/libgit2/1.9.7/src/util/posix.c /usr/src/debug/libgit2/1.9.7/src/util/varint.h /usr/src/debug/libgit2/1.9.7/src/util/varint.c", added "/usr/src/debug/libgit2/1.9.8/src/util/alloc.h /usr/src/debug/libgit2/1.9.8/src/util/strlist.c /usr/src/debug/libgit2/1.9.8/src/util/regexp.c /usr/src/debug/libgit2/1.9.8/src/util/errors.h /usr/src/debug/libgit2/1.9.8/src/util/vector.c /usr/src/debug/libgit2/1.9.8/src/util/alloc.c /usr/src/debug/libgit2/1.9.8/src/util/vector.h /usr/src/debug/libgit2/1.9.8/src/util/errors.c /usr/src/debug/libgit2/1.9.8/src/util/regexp.h /usr/src/debug/libgit2/1.9.8/src/util/strlist.h /usr/src/debug/libgit2/1.9.8/src/util/git2_util.h /usr/src/debug/libgit2/1.9.8/src/util/hashmap.h /usr/src/debug/libgit2/1.9.8/src/util/filebuf.h /usr/src/debug/libgit2/1.9.8/src/util/pool.h /usr/src/debug/libgit2/1.9.
 8/src/util/process.h /usr/src/debug/libgit2/1.9.8/src/util/utf8.h /usr/src/debug/libgit2/1.9.8/src/util/util.c /usr/src/debug/libgit2/1.9.8/src/util/utf8.c /usr/src/debug/libgit2/1.9.8/src/util/filebuf.c /usr/src/debug/libgit2/1.9.8/src/util/pool.c /usr/src/debug/libgit2/1.9.8/src/util/util.h /usr/src/debug/libgit2/1.9.8/src/util/tsort.c /usr/src/debug/libgit2/1.9.8/src/util/hash.h /usr/src/debug/libgit2/1.9.8/src/util/wildmatch.h /usr/src/debug/libgit2/1.9.8/src/util/rand.h /usr/src/debug/libgit2/1.9.8/src/util/fs_path.h /usr/src/debug/libgit2/1.9.8/src/util/wildmatch.c /usr/src/debug/libgit2/1.9.8/src/util/hash.c /usr/src/debug/libgit2/1.9.8/src/util/fs_path.c /usr/src/debug/libgit2/1.9.8/src/util/rand.c /usr/src/debug/libgit2/1.9.8/src/util/bitvec.h /usr/src/debug/libgit2/1.9.8/src/util/map.h /usr/src/debug/libgit2/1.9.8/src/util/pqueue.h /usr/src/debug/libgit2/1.9.8/src/util/net.h /usr/src/debug/libgit2/1.9.8/src/util/zstream.c /usr/src/debug/libgit2/1.9.8/src/util/pqueue.c /usr
 /src/debug/libgit2/1.9.8/src/util/array.h /usr/src/debug/libgit2/1.9.8/src/util/zstream.h /usr/src/debug/libgit2/1.9.8/src/util/net.c /usr/src/debug/libgit2/1.9.8/src/util/hashmap_str_icase.h /usr/src/debug/libgit2/1.9.8/src/util/thread.c /usr/src/debug/libgit2/1.9.8/src/util/sortedcache.c /usr/src/debug/libgit2/1.9.8/src/util/str.h /usr/src/debug/libgit2/1.9.8/src/util/integer.h /usr/src/debug/libgit2/1.9.8/src/util/sortedcache.h /usr/src/debug/libgit2/1.9.8/src/util/str.c /usr/src/debug/libgit2/1.9.8/src/util/thread.h /usr/src/debug/libgit2/1.9.8/src/util/date.c /usr/src/debug/libgit2/1.9.8/src/util/runtime.c /usr/src/debug/libgit2/1.9.8/src/util/hashmap_str.h /usr/src/debug/libgit2/1.9.8/src/util/futils.c /usr/src/debug/libgit2/1.9.8/src/util/posix.h /usr/src/debug/libgit2/1.9.8/src/util/date.h /usr/src/debug/libgit2/1.9.8/src/util/runtime.h /usr/src/debug/libgit2/1.9.8/src/util/futils.h /usr/src/debug/libgit2/1.9.8/src/util/posix.c /usr/src/debug/libgit2/1.9.8/src/util/varint.h 
 /usr/src/debug/libgit2/1.9.8/src/util/varint.c"
packages/x86-64-v3-poky-linux/libgit2/libgit2-src: PKGSIZE changed from 4748689 to 4781008 (+1%)
packages/x86-64-v3-poky-linux/libgit2/libgit2-staticdev: PKGV changed from 1.9.7 [default] to 1.9.8 [default]
packages/x86-64-v3-poky-linux/libgit2/libgit2-staticdev: PV changed from "1.9.7" to "1.9.8"
packages/x86-64-v3-poky-linux/libgit2/libgit2: PKGV changed from 1.9.7 [default] to 1.9.8 [default]
packages/x86-64-v3-poky-linux/libgit2/libgit2: PV changed from "1.9.7" to "1.9.8"
packages/x86-64-v3-poky-linux/libgit2/libgit2: FILELIST: removed "/usr/lib/libgit2.so.1.9.7", added "/usr/lib/libgit2.so.1.9.8"
packages/x86-64-v3-poky-linux/libgit2/libgit2: PKGSIZE changed from 2860336 to 2897200 (+1%)
Changes to packages/x86-64-v3-poky-linux/libgit2 (sysroot):
  /usr/lib/libgit2.so.1.9 changed symlink target from libgit2.so.1.9.7 to libgit2.so.1.9.8
  /usr/lib/libgit2.so.1.9.7 moved to /usr/lib/libgit2.so.1.9.8

--===============8703908170274732451==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libgit2-changelog.txt"

v1.9.8
------

This is a security release with several changes.

  A crafted tree with a symlink and a directory of the same name could
  cause checkout to write or remove files through the symlink. libgit2
  now rejects duplicate tree entry names and doesn't follow symlinks
  in the leading path of files it writes or removes.

  - GHSA-9346-3g96-rxw8 (reported by @HughLewis20)
  - GHSA-7jgv-6j49-7xhr (reported by @euriconicacio)

  Applying a crafted patch to the working directory could follow a
  symlink in the leading path and write outside the working directory.
  libgit2 now refuses to apply patches through symlinks.

  - GHSA-mg45-xxh9-48x3 - reported by @CuB3y0nd
  - GHSA-v33w-7x44-624p - reported by Michael Kim (@seslo82)
  - GHSA-9v9r-jc77-4qjm - reported by @Sissy0022 and @jalal-82

  During merge operations, if the conflict filename suffix included
  path separators, files could be written outside the working
  directory. Labels are now flattened similarly to git.

  - GHSA-7pgc-27cg-m868 - reported by @izzysec

  The paths of conflict entries were written without the usual path
  checks, so a crafted tree could write into .git or outside the
  working directory.

  - GHSA-45q8-xj86-49x5 - reported by @alepacheco
  - GHSA-3cr3-9gx4-948m - reported by @4n86rakam1

  On case-insensitive filesystems, checkout's directory cache was not
  invalidated when a directory was replaced by a symlink. A crafted
  repository could then write through the symlink, for example over
  .git/config.

  - GHSA-cfj8-gwwr-ghw4 - @kitknox
  - GHSA-fhx3-hc36-hr6m - Zachariah Mithani (AploSec)

  A tree entry name containing a path separator could cause checkout
  to write through a symlinked parent directory. Checkout no longer
  follows symlinks in the leading path.

  - GHSA-vvqg-227f-7j3w - reported by @thomas-chauchefoin-tob

  Merge directory/file conflict detection only compared adjacent
  entries, so a conflict file could be written through a symlink that
  was kept.

  - GHSA-983m-x2hp-5mfj - reported by Zachariah Mithani (AploSec)

  Recursive directory removal during a forced checkout could descend
  through an intermediate symlink and remove files outside the working
  directory.

  - GHSA-j8hq-x7pm-v8fm - reported by @booxter
  - GHSA-2g7x-qmw2-g6cg - reported by @IanHollow

  Percent-encoded control characters in a URL's host or userinfo were
  decoded and written into HTTP proxy CONNECT requests. URLs with
  control characters are now rejected.

  - GHSA-crh9-r6x9-3h4c - reported by zx (Jace) (@manus-use)

  A patch whose hunk lines contain NUL bytes could make the parser
  read past the end of a heap allocation, and leak heap memory into
  the rendered diff.

  - GHSA-7h23-68g7-c2v6 - reported by Calif.io, in collaboration with
  Anthropic.

  The function didn't enforce the requested object type, so callers
  could treat (for example) a blob as a tree.

  - GHSA-6vm9-x3m6-rcc4 - reported by @msuozzo

  The maximum object size added for CVE-2026-53585 was only enforced
  for delta objects. A malicious remote could send a small pack
  declaring a huge base object and exhaust memory.

  - GHSA-gm46-mpxf-7mwp - reported by @g4lb
  - GHSA-w8x5-64wh-978m - reported by @zachmga
  - GHSA-wx5v-vg48-m2x3 - reported by @Hebing123

  Applying a parsed diff changes it, so a second apply read one byte
  before a heap buffer.

  - GHSA-5qqv-mgjh-3qc7 - reported by @alepacheco

  The commit-graph checksum field was sized for SHA-1, so loading a
  commit-graph in a SHA-256 repository overflowed a heap buffer.

  - GHSA-938v-4265-7754 - reported by @smaeljaish771.
  - GHSA-cf8m-p6xf-7c8v - reported by @btarr-vc

  A SHA-1 object ID could reach the SHA-256 loose object backend (and
  vice versa) when a remote advertises a different object format. The
  ODB now rejects object IDs of the wrong type, and push checks the
  remote's object format.

  - GHSA-cwpg-43gc-2778 - reported by @smaeljaish771.

In addition, changes have been ported from the main branch to update
CI builds.

--===============8703908170274732451==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libgit2-upgrade-1.9.7-1.9.8.patch"

RnJvbSA4YmMxMGM1MDI5ODhiMTFmYmRiYjQwODk0ZDI1ODgwZjQxMjU4NjdhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDY6NDQ6MTEgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJnaXQyOiB1cGdyYWRlIDEuOS43IC0+IDEuOS44Cgp2MS45LjgKLS0tLS0tCgpUaGlzIGlzIGEg
c2VjdXJpdHkgcmVsZWFzZSB3aXRoIHNldmVyYWwgY2hhbmdlcy4KCiAgQSBjcmFmdGVkIHRyZWUg
d2l0aCBhIHN5bWxpbmsgYW5kIGEgZGlyZWN0b3J5IG9mIHRoZSBzYW1lIG5hbWUgY291bGQKICBj
YXVzZSBjaGVja291dCB0byB3cml0ZSBvciByZW1vdmUgZmlsZXMgdGhyb3VnaCB0aGUgc3ltbGlu
ay4gbGliZ2l0MgogIG5vdyByZWplY3RzIGR1cGxpY2F0ZSB0cmVlIGVudHJ5IG5hbWVzIGFuZCBk
b2Vzbid0IGZvbGxvdyBzeW1saW5rcwogIGluIHRoZSBsZWFkaW5nIHBhdGggb2YgZmlsZXMgaXQg
d3JpdGVzIG9yIHJlbW92ZXMuCgogIC0gR0hTQS05MzQ2LTNnOTYtcnh3OCAocmVwb3J0ZWQgYnkg
QEh1Z2hMZXdpczIwKQogIC0gR0hTQS03amd2LTZqNDktN3hociAocmVwb3J0ZWQgYnkgQGV1cmlj
b25pY2FjaW8pCgogIEFwcGx5aW5nIGEgY3JhZnRlZCBwYXRjaCB0byB0aGUgd29ya2luZyBkaXJl
Y3RvcnkgY291bGQgZm9sbG93IGEKICBzeW1saW5rIGluIHRoZSBsZWFkaW5nIHBhdGggYW5kIHdy
aXRlIG91dHNpZGUgdGhlIHdvcmtpbmcgZGlyZWN0b3J5LgogIGxpYmdpdDIgbm93IHJlZnVzZXMg
dG8gYXBwbHkgcGF0Y2hlcyB0aHJvdWdoIHN5bWxpbmtzLgoKICAtIEdIU0EtbWc0NS14eGg5LTQ4
eDMgLSByZXBvcnRlZCBieSBAQ3VCM3kwbmQKICAtIEdIU0EtdjMzdy03eDQ0LTYyNHAgLSByZXBv
cnRlZCBieSBNaWNoYWVsIEtpbSAoQHNlc2xvODIpCiAgLSBHSFNBLTl2OXItamM3Ny00cWptIC0g
cmVwb3J0ZWQgYnkgQFNpc3N5MDAyMiBhbmQgQGphbGFsLTgyCgogIER1cmluZyBtZXJnZSBvcGVy
YXRpb25zLCBpZiB0aGUgY29uZmxpY3QgZmlsZW5hbWUgc3VmZml4IGluY2x1ZGVkCiAgcGF0aCBz
ZXBhcmF0b3JzLCBmaWxlcyBjb3VsZCBiZSB3cml0dGVuIG91dHNpZGUgdGhlIHdvcmtpbmcKICBk
aXJlY3RvcnkuIExhYmVscyBhcmUgbm93IGZsYXR0ZW5lZCBzaW1pbGFybHkgdG8gZ2l0LgoKICAt
IEdIU0EtN3BnYy0yN2NnLW04NjggLSByZXBvcnRlZCBieSBAaXp6eXNlYwoKICBUaGUgcGF0aHMg
b2YgY29uZmxpY3QgZW50cmllcyB3ZXJlIHdyaXR0ZW4gd2l0aG91dCB0aGUgdXN1YWwgcGF0aAog
IGNoZWNrcywgc28gYSBjcmFmdGVkIHRyZWUgY291bGQgd3JpdGUgaW50byAuZ2l0IG9yIG91dHNp
ZGUgdGhlCiAgd29ya2luZyBkaXJlY3RvcnkuCgogIC0gR0hTQS00NXE4LXhqODYtNDl4NSAtIHJl
cG9ydGVkIGJ5IEBhbGVwYWNoZWNvCiAgLSBHSFNBLTNjcjMtOWd4NC05NDhtIC0gcmVwb3J0ZWQg
YnkgQDRuODZyYWthbTEKCiAgT24gY2FzZS1pbnNlbnNpdGl2ZSBmaWxlc3lzdGVtcywgY2hlY2tv
dXQncyBkaXJlY3RvcnkgY2FjaGUgd2FzIG5vdAogIGludmFsaWRhdGVkIHdoZW4gYSBkaXJlY3Rv
cnkgd2FzIHJlcGxhY2VkIGJ5IGEgc3ltbGluay4gQSBjcmFmdGVkCiAgcmVwb3NpdG9yeSBjb3Vs
ZCB0aGVuIHdyaXRlIHRocm91Z2ggdGhlIHN5bWxpbmssIGZvciBleGFtcGxlIG92ZXIKICAuZ2l0
L2NvbmZpZy4KCiAgLSBHSFNBLWNmajgtZ3d3ci1naHc0IC0gQGtpdGtub3gKICAtIEdIU0EtZmh4
My1oYzM2LWhyNm0gLSBaYWNoYXJpYWggTWl0aGFuaSAoQXBsb1NlYykKCiAgQSB0cmVlIGVudHJ5
IG5hbWUgY29udGFpbmluZyBhIHBhdGggc2VwYXJhdG9yIGNvdWxkIGNhdXNlIGNoZWNrb3V0CiAg
dG8gd3JpdGUgdGhyb3VnaCBhIHN5bWxpbmtlZCBwYXJlbnQgZGlyZWN0b3J5LiBDaGVja291dCBu
byBsb25nZXIKICBmb2xsb3dzIHN5bWxpbmtzIGluIHRoZSBsZWFkaW5nIHBhdGguCgogIC0gR0hT
QS12dnFnLTIyN2YtN2ozdyAtIHJlcG9ydGVkIGJ5IEB0aG9tYXMtY2hhdWNoZWZvaW4tdG9iCgog
IE1lcmdlIGRpcmVjdG9yeS9maWxlIGNvbmZsaWN0IGRldGVjdGlvbiBvbmx5IGNvbXBhcmVkIGFk
amFjZW50CiAgZW50cmllcywgc28gYSBjb25mbGljdCBmaWxlIGNvdWxkIGJlIHdyaXR0ZW4gdGhy
b3VnaCBhIHN5bWxpbmsgdGhhdAogIHdhcyBrZXB0LgoKICAtIEdIU0EtOTgzbS14MmhwLTVtZmog
LSByZXBvcnRlZCBieSBaYWNoYXJpYWggTWl0aGFuaSAoQXBsb1NlYykKCiAgUmVjdXJzaXZlIGRp
cmVjdG9yeSByZW1vdmFsIGR1cmluZyBhIGZvcmNlZCBjaGVja291dCBjb3VsZCBkZXNjZW5kCiAg
dGhyb3VnaCBhbiBpbnRlcm1lZGlhdGUgc3ltbGluayBhbmQgcmVtb3ZlIGZpbGVzIG91dHNpZGUg
dGhlIHdvcmtpbmcKICBkaXJlY3RvcnkuCgogIC0gR0hTQS1qOGhxLXg3cG0tdjhmbSAtIHJlcG9y
dGVkIGJ5IEBib294dGVyCiAgLSBHSFNBLTJnN3gtcW13Mi1nNmNnIC0gcmVwb3J0ZWQgYnkgQElh
bkhvbGxvdwoKICBQZXJjZW50LWVuY29kZWQgY29udHJvbCBjaGFyYWN0ZXJzIGluIGEgVVJMJ3Mg
aG9zdCBvciB1c2VyaW5mbyB3ZXJlCiAgZGVjb2RlZCBhbmQgd3JpdHRlbiBpbnRvIEhUVFAgcHJv
eHkgQ09OTkVDVCByZXF1ZXN0cy4gVVJMcyB3aXRoCiAgY29udHJvbCBjaGFyYWN0ZXJzIGFyZSBu
b3cgcmVqZWN0ZWQuCgogIC0gR0hTQS1jcmg5LXI2eDktM2g0YyAtIHJlcG9ydGVkIGJ5IHp4IChK
YWNlKSAoQG1hbnVzLXVzZSkKCiAgQSBwYXRjaCB3aG9zZSBodW5rIGxpbmVzIGNvbnRhaW4gTlVM
IGJ5dGVzIGNvdWxkIG1ha2UgdGhlIHBhcnNlcgogIHJlYWQgcGFzdCB0aGUgZW5kIG9mIGEgaGVh
cCBhbGxvY2F0aW9uLCBhbmQgbGVhayBoZWFwIG1lbW9yeSBpbnRvCiAgdGhlIHJlbmRlcmVkIGRp
ZmYuCgogIC0gR0hTQS03aDIzLTY4ZzctYzJ2NiAtIHJlcG9ydGVkIGJ5IENhbGlmLmlvLCBpbiBj
b2xsYWJvcmF0aW9uIHdpdGgKICBBbnRocm9waWMuCgogIFRoZSBmdW5jdGlvbiBkaWRuJ3QgZW5m
b3JjZSB0aGUgcmVxdWVzdGVkIG9iamVjdCB0eXBlLCBzbyBjYWxsZXJzCiAgY291bGQgdHJlYXQg
KGZvciBleGFtcGxlKSBhIGJsb2IgYXMgYSB0cmVlLgoKICAtIEdIU0EtNnZtOS14M202LXJjYzQg
LSByZXBvcnRlZCBieSBAbXN1b3p6bwoKICBUaGUgbWF4aW11bSBvYmplY3Qgc2l6ZSBhZGRlZCBm
b3IgQ1ZFLTIwMjYtNTM1ODUgd2FzIG9ubHkgZW5mb3JjZWQKICBmb3IgZGVsdGEgb2JqZWN0cy4g
QSBtYWxpY2lvdXMgcmVtb3RlIGNvdWxkIHNlbmQgYSBzbWFsbCBwYWNrCiAgZGVjbGFyaW5nIGEg
aHVnZSBiYXNlIG9iamVjdCBhbmQgZXhoYXVzdCBtZW1vcnkuCgogIC0gR0hTQS1nbTQ2LW1weGYt
N213cCAtIHJlcG9ydGVkIGJ5IEBnNGxiCiAgLSBHSFNBLXc4eDUtNjR3aC05NzhtIC0gcmVwb3J0
ZWQgYnkgQHphY2htZ2EKICAtIEdIU0Etd3g1di12ZzQ4LW0yeDMgLSByZXBvcnRlZCBieSBASGVi
aW5nMTIzCgogIEFwcGx5aW5nIGEgcGFyc2VkIGRpZmYgY2hhbmdlcyBpdCwgc28gYSBzZWNvbmQg
YXBwbHkgcmVhZCBvbmUgYnl0ZQogIGJlZm9yZSBhIGhlYXAgYnVmZmVyLgoKICAtIEdIU0EtNXFx
di1tZ2poLTNxYzcgLSByZXBvcnRlZCBieSBAYWxlcGFjaGVjbwoKICBUaGUgY29tbWl0LWdyYXBo
IGNoZWNrc3VtIGZpZWxkIHdhcyBzaXplZCBmb3IgU0hBLTEsIHNvIGxvYWRpbmcgYQogIGNvbW1p
dC1ncmFwaCBpbiBhIFNIQS0yNTYgcmVwb3NpdG9yeSBvdmVyZmxvd2VkIGEgaGVhcCBidWZmZXIu
CgogIC0gR0hTQS05Mzh2LTQyNjUtNzc1NCAtIHJlcG9ydGVkIGJ5IEBzbWFlbGphaXNoNzcxLgog
IC0gR0hTQS1jZjhtLXA2eGYtN2M4diAtIHJlcG9ydGVkIGJ5IEBidGFyci12YwoKICBBIFNIQS0x
IG9iamVjdCBJRCBjb3VsZCByZWFjaCB0aGUgU0hBLTI1NiBsb29zZSBvYmplY3QgYmFja2VuZCAo
YW5kCiAgdmljZSB2ZXJzYSkgd2hlbiBhIHJlbW90ZSBhZHZlcnRpc2VzIGEgZGlmZmVyZW50IG9i
amVjdCBmb3JtYXQuIFRoZQogIE9EQiBub3cgcmVqZWN0cyBvYmplY3QgSURzIG9mIHRoZSB3cm9u
ZyB0eXBlLCBhbmQgcHVzaCBjaGVja3MgdGhlCiAgcmVtb3RlJ3Mgb2JqZWN0IGZvcm1hdC4KCiAg
LSBHSFNBLWN3cGctNDNnYy0yNzc4IC0gcmVwb3J0ZWQgYnkgQHNtYWVsamFpc2g3NzEuCgpJbiBh
ZGRpdGlvbiwgY2hhbmdlcyBoYXZlIGJlZW4gcG9ydGVkIGZyb20gdGhlIG1haW4gYnJhbmNoIHRv
IHVwZGF0ZQpDSSBidWlsZHMuCi0tLQogLi4uMS1jbWFrZS1tYXJrLXN5c3RlbS1saWJyYXJpZXMt
YXJlLXByaXZhdGUtbGluay1saWJyYXJpLnBhdGNoIHwgMiArLQogLi4uL2xpYmdpdDIve2xpYmdp
dDJfMS45LjcuYmIgPT4gbGliZ2l0Ml8xLjkuOC5iYn0gICAgICAgICAgICAgIHwgMiArLQogMiBm
aWxlcyBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCiByZW5hbWUgbWV0
YS9yZWNpcGVzLXN1cHBvcnQvbGliZ2l0Mi97bGliZ2l0Ml8xLjkuNy5iYiA9PiBsaWJnaXQyXzEu
OS44LmJifSAoOTMlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmdpdDIv
ZmlsZXMvMDAwMS1jbWFrZS1tYXJrLXN5c3RlbS1saWJyYXJpZXMtYXJlLXByaXZhdGUtbGluay1s
aWJyYXJpLnBhdGNoIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliZ2l0Mi9maWxlcy8wMDAxLWNt
YWtlLW1hcmstc3lzdGVtLWxpYnJhcmllcy1hcmUtcHJpdmF0ZS1saW5rLWxpYnJhcmkucGF0Y2gK
aW5kZXggOTNmMWYzYTg3MC4uOGU3NzY5OTAzMSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLXN1
cHBvcnQvbGliZ2l0Mi9maWxlcy8wMDAxLWNtYWtlLW1hcmstc3lzdGVtLWxpYnJhcmllcy1hcmUt
cHJpdmF0ZS1saW5rLWxpYnJhcmkucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGli
Z2l0Mi9maWxlcy8wMDAxLWNtYWtlLW1hcmstc3lzdGVtLWxpYnJhcmllcy1hcmUtcHJpdmF0ZS1s
aW5rLWxpYnJhcmkucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDQxMDQ4ODA2YWVjOGE0Yjcx
ZjNjY2YxMWZkZWRiZWM4ODA4MGE2NzUgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIGM1
NjIyODcwNDU1MzI2NzZkNjQzZmY5MjA3MTM2OTk0MzRmMDZmZjQgTW9uIFNlcCAxNyAwMDowMDow
MCAyMDAxCiBGcm9tOiBSb3NzIEJ1cnRvbiA8cm9zcy5idXJ0b25AYXJtLmNvbT4KIERhdGU6IFRo
dSwgMjMgSnVsIDIwMjYgMTc6MzU6MjMgKzAxMDAKIFN1YmplY3Q6IFtQQVRDSF0gY21ha2U6IG1h
cmsgc3lzdGVtIGxpYnJhcmllcyBhcmUgcHJpdmF0ZSBsaW5rIGxpYnJhcmllcwpkaWZmIC0tZ2l0
IGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliZ2l0Mi9saWJnaXQyXzEuOS43LmJiIGIvbWV0YS9y
ZWNpcGVzLXN1cHBvcnQvbGliZ2l0Mi9saWJnaXQyXzEuOS44LmJiCnNpbWlsYXJpdHkgaW5kZXgg
OTMlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmdpdDIvbGliZ2l0Ml8xLjku
Ny5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliZ2l0Mi9saWJnaXQyXzEuOS44
LmJiCmluZGV4IDJkZTM1MDNhYWMuLmQwNjE1OTYyY2MgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBl
cy1zdXBwb3J0L2xpYmdpdDIvbGliZ2l0Ml8xLjkuNy5iYgorKysgYi9tZXRhL3JlY2lwZXMtc3Vw
cG9ydC9saWJnaXQyL2xpYmdpdDJfMS45LjguYmIKQEAgLTgsNyArOCw3IEBAIERFUEVORFMgPSAi
Y3VybCBvcGVuc3NsIHpsaWIgbGlic3NoMiBsaWJnY3J5cHQgbGlicGNyZTIiCiBTUkNfVVJJID0g
ImdpdDovL2dpdGh1Yi5jb20vbGliZ2l0Mi9saWJnaXQyLmdpdDticmFuY2g9bWFpbnQvdjEuOTtw
cm90b2NvbD1odHRwczt0YWc9diR7UFZ9IFwKICAgICAgICAgICAgZmlsZTovLzAwMDEtY21ha2Ut
bWFyay1zeXN0ZW0tbGlicmFyaWVzLWFyZS1wcml2YXRlLWxpbmstbGlicmFyaS5wYXRjaCIKIAot
U1JDUkVWID0gIjQ5ZTQwOGIzMjA4YmMzMDkzNzU3YTFjMmRiOTM4ZDM1OTBmM2Y0MTIiCitTUkNS
RVYgPSAiMjJlYmJlNmIwNDA0OGRlNTFiNzRkNDczNWRlNDg1MDNmOWYzYTdiNiIKIAogaW5oZXJp
dCBjbWFrZQogCi0tIAoyLjQ3LjEKCg==

--===============8703908170274732451==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libgit2/libgit2: FILELIST: removed "/usr/lib/libgit2.so.1.9.7", added "/usr/lib/libgit2.so.1.9.8"
Changes to packages/x86-64-v3-poky-linux/libgit2 (sysroot):
  /usr/lib/libgit2.so.1.9 changed symlink target from libgit2.so.1.9.7 to libgit2.so.1.9.8
  /usr/lib/libgit2.so.1.9.7 moved to /usr/lib/libgit2.so.1.9.8

--===============8703908170274732451==--
