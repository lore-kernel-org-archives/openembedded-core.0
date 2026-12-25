Received: from a27-30.smtp-out.us-west-2.amazonses.com (a27-30.smtp-out.us-west-2.amazonses.com [54.240.27.30])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22414.1798176964977392664
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 21:36:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=rqKl9gTc;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=CutXfiL3;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.30, mailfrom: 010101a2abb2fefa-58d2d677-a964-40f1-aae4-d3e07f33d4c5-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798176964;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=4545RF7aEEjztsOJ7Y3KYFOOM9nMLRaOnJXEhdYvcHo=;
	b=rqKl9gTcH4/h4F0lNMtjmU8uaRDjOextPtJJGP1mMC8su33OhRDNM+Kh5UeA9wmE
	pQFTZ8jG+o9mw/fSktPA7DTAX+Nqrn72JpNWzrdYoZUnyJs5C5BMi2bZNlGsyzyu5oc
	/QRLLz5aRUHtDiUZvZmagweg1iOfzjHVKTsMkx+I=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798176964;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=4545RF7aEEjztsOJ7Y3KYFOOM9nMLRaOnJXEhdYvcHo=;
	b=CutXfiL36vKsEuCoM+rPuboa3dc2xFuyieJf+ig9eljkiyxgGsO7/FA4OL3GONUm
	EuIVidO7HieWK+noi7ZIZ7WrlGEFQd/8noSrSyyT7tzV8mu8z9TURK3dRQWJT+kkEfd
	OjDIYs0QpJqJYwNfTr+PrTolxG3SlmFM4Dufhozg=
Content-Type: multipart/mixed; boundary="===============8114062868417397218=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Denys Dmytriyenko <denis@denix.org>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] lz4: upgrading to 1.12.0 SUCCEEDED
Message-ID: <010101a2abb2fefa-58d2d677-a964-40f1-aae4-d3e07f33d4c5-000000@us-west-2.amazonses.com>
Date: Fri, 25 Dec 2026 05:36:04 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.25-54.240.27.30
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 05:36:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253668

--===============8114062868417397218==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *lz4* to *1.12.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-lz4-upgrade-1.11.1-1.12.0.patch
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
From 6965bd2444c5ed51827de236296694e98cc17a4c Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 25 Dec 2026 05:35:57 +0000
Subject: [PATCH] lz4: upgrade 1.11.1 -> 1.12.0

v1.12.0
cli  : default blocks are linked, of 256 KB (`-B5 -BD`, was `-B7 -BI`) : earlier
output, less memory
cli  : automatic nb of compression threads leaves more cores to the system : 1 +
1/4 (was 1 + 1/8)
cli  : `--no-frame-crc` no longer skips block checksums on decompression (`--no-
crc` does)
cli  : `lz4 -t` tests every file argument, not only the first, by @immanuwell
cli  : symbolic link inputs are refused unless `-f` (like `gzip`) ; `-r` ignores
symlinks and Windows junctions
cli  : overwriting a regular file or symlink unlinks and recreates it instead of
truncating in place
cli  : `-r` opens files via directory descriptors ; output attributes applied
via fd without setuid bits
cli  : decompression opens the source before overwriting an existing
destination, by @immanuwell
cli  : `lz4 - file` no longer consumes piped `stdin` for the overwrite prompt,
by @immanuwell
cli  : `-r` on Windows now includes files without the archive attribute
cli  : `lz4 -d` no longer seeks on pipes for skippable frames (fixes Solaris
pipes), by @psumbera
fix  : `LZ4F_decompress()` linked-block corruption when `dst` immediately
follows internal buffer (jemalloc), reported by @othmanekn
fix  : in-place decompression margin too small since v1.11.0 : recompile with
enlarged `LZ4_DECOMPRESS_INPLACE_MARGIN()`, reported by @arshsmith1
fix  : in-place compression uses `memmove` for overlapping last literals, by
@Subhan1794
fix  : `LZ4_saveDictHC()` could corrupt subsequent blocks when truncating a
prefix with an attached dictionary
fix  : `LZ4_compress_destSize()` rare edge case on truncated matches (since
v1.11.0)
fix  : `LZ4_attach_dictionary()` and `LZ4_attach_HC_dictionary()` now replace
prior stream history as documented
fix  : HC streaming (`LZ4_saveDictHC()`, `LZ4_compress_HC_continue()`) handles
prefixes of 2 GB or more
fix  : 32-bit address-space bounds checks in compression and decompression near
4 GB and on malformed input
fix  : `lz4file` size/offset overflow checks and persistent write error
reporting, by @bro4all
fix  : `lz4 -l` starts worker threads on demand instead of one per core at once
(since v1.10.0)
fix  : multi-threaded `lz4 -d` writes output decoded before an error instead of
discarding it (since v1.10.0), reported by @akashdeshmukh-git
perf : faster dictionary decompression : up to 2x on small blocks, up to +45% on
linked-block frames
perf : faster linked-block streaming decompression (`LZ4F_decompress()`,
`lz4file`, `lz4 -d`) : up to +24%
perf : `lz4frame` lazy buffer allocation saves up to 8 MB/dctx and 4 MB/cctx ;
up to 12x faster fresh dctx, 3x fresh cctx
perf : faster streaming compression of 64 KB linked blocks
(`LZ4F_compressUpdate()`, `LZ4F_write()`) : +12-21%
perf : faster content checksums in gcc x86-64 builds without SSE4.1 (up to +133%
compression and decompression)
perf : faster `lz4 -d` and `lz4 -t` with content checksums via a dedicated
hashing thread (up to +39% on silesia)
perf : faster `lz4 -d` and `lz4 -t` on multiple, small, or concatenated frames
(up to 5x)
perf : lower `lz4 -d` latency on slow inputs : first block decoded as it arrives
(40 ms -> 3 ms at 1 Gb/s)
perf : faster multi-threaded compression with content checksums via a dedicated
hashing thread (up to +40%)
perf : multi-threaded 64/256 KB blocks use 512 KB jobs (was 1 MB) : half memory,
up to 1.9x faster (linked output changes)
perf : faster HC levels 3-12 (+2-13% x86-64, up to +28% on 4 KB zram pages by
@mwilczy ; L9-10 output changes)
perf : faster small-block HC compression (+7-79% on 0.5-4 KB blocks) and -124 KB
RSS on fresh states
api  : `LZ4F_setProgressiveDecoding()` (static) : `LZ4F_decompress()` outputs
the first block as it arrives
api  : `LZ4_decompress_incomplete()` (static) : decodes the beginning of a block
before the rest arrives
api  : `LZ4F_decompressOptions_t.skipChecksums` can skip block or content
checksums separately (`LZ4F_skipChecksums_t`)
api  : `LZ4F_getFrameInfo()` called with no input after a frame ends returns
that frame's parameters
api  : `LZ4F_decompress()` requires `LZ4F_resetDecompressionContext()` after an
error (`LZ4F_ERROR_decompressionState_needsReset`)
api  : `lz4frame` rejects invalid descriptor flags, partial `LZ4F_CustomMem`,
and blocks exceeding `contentSize` early
api  : `LZ4F_ErrorEnum` (replaces `LZ4F_errorCodes`, typedef kept) and
`LZ4F_encodeError()` (static)
api  : promoted to stable : `LZ4F_getBlockSize()`
build: `LZ4_FREESTANDING` now supports the frame decoder (see `lib/README.md`),
requested by @paulmenzel
build: `LZ4_STATIC_LINKING_ONLY_DISABLE_MEMORY_ALLOCATION` returns `NULL` (with
warning) and avoids `malloc()` in `lz4frame`/`lz4file`
build: `LZ4_STATIC_LINKING_ONLY_DISABLE_DECOMPRESS_FAST` compiles out deprecated
`LZ4_decompress_fast*()` (static linking), by @Amsamms
build: Windows ARM64 CI and release package, by @Harishmcw
build: OS400 build regression fixed (since v1.11.0), reported by @jonrumsey
build: cmake minimum version raised to 3.10 (was 3.5), MinGW-w64 fix

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 .../lz4/{lz4_1.11.1.bb => lz4_1.12.0.bb}      | 27 +++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)
 rename meta/recipes-support/lz4/{lz4_1.11.1.bb => lz4_1.12.0.bb} (58%)

diff --git a/meta/recipes-support/lz4/lz4_1.11.1.bb b/meta/recipes-support/lz4/lz4_1.12.0.bb
similarity index 58%
rename from meta/recipes-support/lz4/lz4_1.11.1.bb
rename to meta/recipes-support/lz4/lz4_1.12.0.bb
index 47fa5117f2..0798af14b3 100644
--- a/meta/recipes-support/lz4/lz4_1.11.1.bb
+++ b/meta/recipes-support/lz4/lz4_1.12.0.bb
@@ -1,16 +1,39 @@
+# FIXME: the LIC_FILES_CHKSUM values have been updated by 'devtool upgrade'.
+# The following is the difference between the old and the new license text.
+# Please update the LICENSE value if needed, and summarize the changes in
+# the commit message via 'License-Update:' tag.
+# (example: 'License-Update: copyright years updated.')
+#
+# The changes:
+#
+# --- programs/COPYING
+# +++ programs/COPYING
+# @@ -8,8 +8,7 @@
+#  GNU GENERAL PUBLIC LICENSE
+#  Version 2, June 1991
+#  
+# -Copyright (C) 1989, 1991 Free Software Foundation, Inc.
+# -51 Franklin Street, Fifth Floor, Boston, MA 02110-1301, USA
+# +Copyright (C) 1989, 1991 Free Software Foundation, Inc., <https://fsf.org/>
+#  
+#  Everyone is permitted to copy and distribute verbatim copies of this license document, but changing it is not allowed.
+#  
+# 
+#
+
 SUMMARY = "Extremely Fast Compression algorithm"
 DESCRIPTION = "LZ4 is a very fast lossless compression algorithm, providing compression speed at 400 MB/s per core, scalable with multi-cores CPU. It also features an extremely fast decoder, with speed in multiple GB/s per core, typically reaching RAM speed limits on multi-core systems."
 HOMEPAGE = "https://github.com/lz4/lz4"
 
 LICENSE = "BSD-2-Clause OR GPL-2.0-or-later"
 LIC_FILES_CHKSUM = "file://lib/LICENSE;md5=5cd5f851b52ec832b10eedb3f01f885a \
-                    file://programs/COPYING;md5=492daf447d6db0e5eb344a7922e7ec25 \
+                    file://programs/COPYING;md5=23435305cda056ce470c633a3da42d3b \
                     file://LICENSE;md5=c111c47e301c2ffe8776729b40b44477 \
                     "
 
 PE = "1"
 
-SRCREV = "aa4647fad575d01a874aaaadcdbe8e6a40e072f5"
+SRCREV = "36f36d0f3e59668936da3d2b3a48e85cd1613062"
 
 SRC_URI = "git://github.com/lz4/lz4.git;branch=release;protocol=https;tag=v${PV} \
            file://run-ptest \
-- 
2.47.1


--===============8114062868417397218==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/lz4: SRC_URI changed from "git://github.com/lz4/lz4.git;branch=release;protocol=https;tag=v1.11.1 file://run-ptest" to "git://github.com/lz4/lz4.git;branch=release;protocol=https;tag=v1.12.0 file://run-ptest"
packages/x86-64-v3-poky-linux/lz4: PKGV changed from 1.11.1 [default] to 1.12.0 [default]
packages/x86-64-v3-poky-linux/lz4: PV changed from "1.11.1" to "1.12.0"
packages/x86-64-v3-poky-linux/lz4/lz4-dbg: PKGV changed from 1.11.1 [default] to 1.12.0 [default]
packages/x86-64-v3-poky-linux/lz4/lz4-dbg: PKGSIZE changed from 6128072 to 7507480 (+23%)
packages/x86-64-v3-poky-linux/lz4/lz4-dbg: FILELIST: removed "/usr/lib/.debug/liblz4.so.1.11.1", added "/usr/lib/.debug/liblz4.so.1.12.0"
packages/x86-64-v3-poky-linux/lz4/lz4-dbg: PV changed from "1.11.1" to "1.12.0"
packages/x86-64-v3-poky-linux/lz4/lz4-dev: PKGV changed from 1.11.1 [default] to 1.12.0 [default]
packages/x86-64-v3-poky-linux/lz4/lz4-dev: PKGSIZE changed from 112848 to 120163 (+6%)
packages/x86-64-v3-poky-linux/lz4/lz4-dev: PV changed from "1.11.1" to "1.12.0"
packages/x86-64-v3-poky-linux/lz4/lz4-doc: PKGV changed from 1.11.1 [default] to 1.12.0 [default]
packages/x86-64-v3-poky-linux/lz4/lz4-doc: PKGSIZE changed from 13930 to 14596 (+5%)
packages/x86-64-v3-poky-linux/lz4/lz4-doc: PV changed from "1.11.1" to "1.12.0"
packages/x86-64-v3-poky-linux/lz4/lz4-locale: PKGV changed from 1.11.1 [default] to 1.12.0 [default]
packages/x86-64-v3-poky-linux/lz4/lz4-locale: PV changed from "1.11.1" to "1.12.0"
packages/x86-64-v3-poky-linux/lz4/lz4-ptest: PKGV changed from 1.11.1 [default] to 1.12.0 [default]
packages/x86-64-v3-poky-linux/lz4/lz4-ptest: PKGSIZE changed from 692658 to 917938 (+33%)
packages/x86-64-v3-poky-linux/lz4/lz4-ptest: PV changed from "1.11.1" to "1.12.0"
packages/x86-64-v3-poky-linux/lz4/lz4-src: PKGV changed from 1.11.1 [default] to 1.12.0 [default]
packages/x86-64-v3-poky-linux/lz4/lz4-src: PKGSIZE changed from 1273149 to 1534808 (+21%)
packages/x86-64-v3-poky-linux/lz4/lz4-src: FILELIST: directory renamed /usr/src/debug/lz4/1.11.1/lib -> /usr/src/debug/lz4/1.12.0/lib, directory renamed /usr/src/debug/lz4/1.11.1/tests/tools -> /usr/src/debug/lz4/1.12.0/tests/tools, directory renamed /usr/src/debug/lz4/1.11.1/programs -> /usr/src/debug/lz4/1.12.0/programs, directory renamed /usr/src/debug/lz4/1.11.1/tests/fuzz -> /usr/src/debug/lz4/1.12.0/tests/fuzz, directory renamed /usr/src/debug/lz4/1.11.1/tests/unit -> /usr/src/debug/lz4/1.12.0/tests/unit
packages/x86-64-v3-poky-linux/lz4/lz4-src: PV changed from "1.11.1" to "1.12.0"
packages/x86-64-v3-poky-linux/lz4/lz4-staticdev: PKGV changed from 1.11.1 [default] to 1.12.0 [default]
packages/x86-64-v3-poky-linux/lz4/lz4-staticdev: PV changed from "1.11.1" to "1.12.0"
packages/x86-64-v3-poky-linux/lz4/lz4: PKGV changed from 1.11.1 [default] to 1.12.0 [default]
packages/x86-64-v3-poky-linux/lz4/lz4: PKGSIZE changed from 510065 to 616561 (+21%)
packages/x86-64-v3-poky-linux/lz4/lz4: FILELIST: removed "/usr/lib/liblz4.so.1.11.1", added "/usr/lib/liblz4.so.1.12.0"
packages/x86-64-v3-poky-linux/lz4/lz4: PV changed from "1.11.1" to "1.12.0"
Changes to packages/x86-64-v3-poky-linux/lz4 (sysroot):
  /usr/lib/liblz4.so.1 changed symlink target from liblz4.so.1.11.1 to liblz4.so.1.12.0
  /usr/lib/liblz4.so changed symlink target from liblz4.so.1.11.1 to liblz4.so.1.12.0
  /usr/lib/liblz4.so.1.11.1 moved to /usr/lib/liblz4.so.1.12.0

--===============8114062868417397218==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="bitbake-output-qemuarm_musl.txt"

NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 0 entries from dependency cache.
Parsing recipes...done.
Parsing of 964 .bb files complete (0 cached, 964 parsed). 2017 targets, 65 skipped, 0 masked, 0 errors.
NOTE: Resolving any missing task queue dependencies

Build Configuration:
BB_VERSION           = "2.21.0"
BUILD_SYS            = "x86_64-linux"
NATIVELSBSTRING      = "universal"
TARGET_SYS           = "arm-poky-linux-musleabi"
MACHINE              = "qemuarm"
SDKMACHINE           = "x86_64"
DISTRO               = "poky"
DISTRO_VERSION       = "6.1.99+snapshot-e60c0db997d15cf7e258655e3ef6cfbad998eed2"
TUNE_FEATURES        = "arm vfp cortexa15 neon thumb callconvention-hard"
meta                 = "tmp-auh-upgrades:e60c0db997d15cf7e258655e3ef6cfbad998eed2"
meta-yocto-bsp       
meta-poky            = "master:723daa0e4d7d71ab5125bddccc710998bf04f8e2"
workspace            = "<unknown>:<unknown>"

Initialising tasks...NOTE: The /proc/pressure files can't be read. Continuing build without monitoring pressure
Sstate summary: Wanted 239 Local 223 Mirrors 0 Missed 16 Current 265 (93% match, 96% complete)
done.
NOTE: Executing Tasks
NOTE: Running setscene task 308 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_qa_setscene)
NOTE: Running setscene task 318 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_deb_setscene)
NOTE: Running setscene task 322 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_ipk_setscene)
NOTE: Running setscene task 348 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_package_write_rpm_setscene)
NOTE: Running setscene task 350 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_populate_lic_setscene)
NOTE: Running setscene task 362 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_populate_lic_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_qa_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_deb_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_ipk_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_package_write_rpm_setscene: Succeeded
NOTE: recipe lz4-1_1.12.0-r0: task do_populate_lic_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 374 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/psmisc/psmisc_23.7.bb:do_packagedata_setscene)
NOTE: Running task 939 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_recipe_qa)
NOTE: Running setscene task 378 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.5.bb:do_create_spdx_setscene)
NOTE: Running setscene task 379 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 380 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_spdx_setscene)
NOTE: Running setscene task 381 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_packagedata_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_recipe_qa: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-4.20.5-r0: task do_create_spdx_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 382 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 383 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow-sysroot_4.6.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 384 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_recipe_spdx_setscene)
NOTE: recipe shadow-4.20.5-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 385 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_create_spdx_setscene)
NOTE: Running setscene task 386 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 387 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.5.bb:do_create_recipe_spdx_setscene)
NOTE: recipe ptest-runner-2.5.1-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 393 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.5.bb:do_packagedata_setscene)
NOTE: Running setscene task 395 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_deploy_source_date_epoch_setscene)
NOTE: Running setscene task 397 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/ptest-runner/ptest-runner_2.5.1.bb:do_recipe_qa_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe shadow-4.20.5-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Started
NOTE: recipe shadow-4.20.5-r0: task do_packagedata_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_create_spdx_setscene: Started
NOTE: recipe psmisc-23.7-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 404 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/ncurses/ncurses_6.6.bb:do_packagedata_setscene)
NOTE: recipe shadow-sysroot-4.6-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-passwd-3.6.8-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe lz4-1_1.12.0-r0: task do_recipe_qa: Succeeded
NOTE: Running setscene task 405 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 406 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-passwd/base-passwd_3.6.8.bb:do_packagedata_setscene)
NOTE: Running task 950 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_fetch)
NOTE: recipe base-files-3.0.14-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_deploy_source_date_epoch_setscene: Succeeded
NOTE: recipe ptest-runner-2.5.1-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running setscene task 407 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_recipe_qa_setscene)
NOTE: recipe acl-2.4.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe shadow-4.20.5-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 408 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_spdx_setscene)
NOTE: Running setscene task 409 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_create_recipe_spdx_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 410 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_create_recipe_spdx_setscene)
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_fetch: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-passwd-3.6.8-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_create_recipe_spdx_setscene: Started
NOTE: Running task 958 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_fetch)
NOTE: recipe base-passwd-3.6.8-r0: task do_packagedata_setscene: Succeeded
WARNING: Logfile for failed setscene task is /srv/pokybuild/yocto-worker/auh/build/build/tmp/work/cortexa15t2hf-neon-poky-linux-musleabi/shadow/4.20.5/temp/log.do_packagedata_setscene.2853297
WARNING: Setscene task (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.5.bb:do_packagedata_setscene) failed with exit code '1' - real task will be run instead
NOTE: Running setscene task 415 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.5.bb:do_package_setscene)
NOTE: recipe acl-2.4.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe ncurses-6.6-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe attr-2.6.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libpam-1.7.4-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Started
NOTE: recipe base-files-3.0.14-r0: task do_fetch: Succeeded
NOTE: recipe lz4-1_1.12.0-r0: task do_fetch: Succeeded
NOTE: Running setscene task 417 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 418 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 419 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_spdx_setscene)
NOTE: Running task 964 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_unpack)
NOTE: Running task 969 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_unpack)
NOTE: Running task 971 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_prepare_recipe_sysroot)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Started
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_unpack: Started
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_unpack: Succeeded
NOTE: Running task 972 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_patch)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 422 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_spdx_setscene)
NOTE: recipe attr-2.6.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 423 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 424 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/libtool/libtool-cross_2.6.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_patch: Started
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_patch: Succeeded
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: Running task 974 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_configure)
NOTE: recipe libtool-cross-2.6.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_configure: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 425 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 426 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_configure: Succeeded
NOTE: Running task 975 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_compile)
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_compile: Started
NOTE: recipe shadow-4.20.5-r0: task do_package_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: Running setscene task 427 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_spdx_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 428 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_compile: Succeeded
NOTE: Running task 976 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_install)
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 429 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_spdx_setscene)
NOTE: Running setscene task 430 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 431 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_spdx_setscene)
NOTE: Running setscene task 432 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_spdx_setscene)
NOTE: Running setscene task 433 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_create_recipe_spdx_setscene)
NOTE: recipe lz4-1_1.12.0-r0: task do_unpack: Succeeded
NOTE: Running task 977 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_patch)
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_patch: Started
NOTE: recipe bsd-headers-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_spdx_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running setscene task 434 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 435 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 436 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_create_recipe_spdx_setscene)
NOTE: Running setscene task 437 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc-initial_16.2.bb:do_create_recipe_spdx_setscene)
NOTE: recipe lz4-1_1.12.0-r0: task do_patch: Succeeded
NOTE: Running task 978 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_deploy_source_date_epoch)
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Started
NOTE: recipe base-files-3.0.14-r0: task do_install: Succeeded
NOTE: recipe lz4-1_1.12.0-r0: task do_deploy_source_date_epoch: Started
NOTE: Running task 980 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_package)
NOTE: Running task 981 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot)
NOTE: recipe bsd-headers-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: recipe libgcc-initial-16.2.0-r0: task do_create_recipe_spdx_setscene: Succeeded
NOTE: Running task 998 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_create_recipe_spdx)
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Started
NOTE: recipe base-files-3.0.14-r0: task do_package: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_create_recipe_spdx: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_create_recipe_spdx: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_populate_sysroot: Succeeded
NOTE: recipe lz4-1_1.12.0-r0: task do_deploy_source_date_epoch: Succeeded
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_populate_sysroot unihash changed to 8a33eb8a769d1a4df5978434c2233a97eacebab02c58947da65b8656af48f7e7
NOTE: recipe shadow-4.20.5-r0: task do_package_setscene: Succeeded
NOTE: Running setscene task 438 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/pam/libpam_1.7.4.bb:do_packagedata_setscene)
NOTE: Running setscene task 442 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/acl_2.4.0.bb:do_packagedata_setscene)
NOTE: Running setscene task 443 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.5.bb:do_recipe_qa_setscene)
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-4.20.5-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libpam-1.7.4-r0: task do_packagedata_setscene: Started
NOTE: recipe shadow-4.20.5-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe acl-2.4.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 445 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/attr/attr_2.6.0.bb:do_packagedata_setscene)
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Started
NOTE: recipe attr-2.6.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 450 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb:do_packagedata_setscene)
NOTE: recipe libpam-1.7.4-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Started
NOTE: recipe opkg-utils-0.7.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 461 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 463 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_populate_sysroot_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 466 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 468 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_packagedata_setscene)
NOTE: recipe gcc-runtime-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 469 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 471 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/gcc-runtime_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe gcc-runtime-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe musl-1.2.6+git-r0: task do_packagedata_setscene: Succeeded
NOTE: Running setscene task 473 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_packagedata_setscene)
NOTE: Running setscene task 474 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_packagedata_setscene)
NOTE: Running setscene task 475 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_packagedata_setscene)
NOTE: recipe libgcc-16.2.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 477 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 478 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/gcc/libgcc_16.2.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_package: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe linux-libc-headers-7.2-r0: task do_packagedata_setscene: Succeeded
NOTE: recipe libgcc-16.2.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Running task 1035 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata)
NOTE: recipe musl-1.2.6+git-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 482 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 484 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_populate_sysroot_setscene)
NOTE: Running setscene task 487 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/musl_git.bb:do_recipe_qa_setscene)
NOTE: Running setscene task 490 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_populate_sysroot_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Started
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Started
NOTE: recipe musl-1.2.6+git-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 494 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/libssp-nonshared.bb:do_recipe_qa_setscene)
NOTE: recipe bsd-headers-1.0-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running setscene task 496 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/musl/bsd-headers.bb:do_recipe_qa_setscene)
NOTE: recipe base-files-3.0.14-r0: task do_packagedata: Succeeded
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Started
NOTE: Task /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_packagedata unihash changed to ff2f3a31469fe7e3dfb263cf1242c09603fc78e7fc47e09b8bfcc03a7455ecb7
NOTE: recipe linux-libc-headers-7.2-r0: task do_populate_sysroot_setscene: Succeeded
NOTE: Running task 1053 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-core/base-files/base-files_3.0.14.bb:do_create_spdx)
NOTE: Running setscene task 501 of 504 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-kernel/linux-libc-headers/linux-libc-headers_7.2.bb:do_recipe_qa_setscene)
NOTE: recipe libssp-nonshared-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe bsd-headers-1.0-r0: task do_recipe_qa_setscene: Succeeded
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Started
NOTE: recipe linux-libc-headers-7.2-r0: task do_recipe_qa_setscene: Succeeded
NOTE: Setscene tasks completed
NOTE: Running task 1177 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_prepare_recipe_sysroot)
NOTE: Running task 1218 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-extended/shadow/shadow_4.20.5.bb:do_packagedata)
NOTE: recipe lz4-1_1.12.0-r0: task do_prepare_recipe_sysroot: Started
NOTE: recipe shadow-4.20.5-r0: task do_packagedata: Started
NOTE: recipe base-files-3.0.14-r0: task do_create_spdx: Succeeded
NOTE: recipe lz4-1_1.12.0-r0: task do_prepare_recipe_sysroot: Succeeded
NOTE: Running task 1246 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_configure)
NOTE: recipe lz4-1_1.12.0-r0: task do_configure: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_configure: Succeeded
NOTE: Running task 1247 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_configure_ptest_base)
NOTE: recipe shadow-4.20.5-r0: task do_packagedata: Succeeded
NOTE: recipe lz4-1_1.12.0-r0: task do_configure_ptest_base: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_configure_ptest_base: Succeeded
NOTE: Running task 1256 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_compile)
NOTE: recipe lz4-1_1.12.0-r0: task do_compile: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_compile: Succeeded
NOTE: Running task 1257 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_compile_ptest_base)
NOTE: recipe lz4-1_1.12.0-r0: task do_compile_ptest_base: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_compile_ptest_base: Succeeded
NOTE: Running task 1258 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_install)
NOTE: recipe lz4-1_1.12.0-r0: task do_install: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_install: Succeeded
NOTE: Running task 1259 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_install_ptest_base)
NOTE: recipe lz4-1_1.12.0-r0: task do_install_ptest_base: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_install_ptest_base: Succeeded
NOTE: Running task 1260 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_package)
NOTE: Running task 1261 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_populate_sysroot)
NOTE: recipe lz4-1_1.12.0-r0: task do_populate_sysroot: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_package: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_populate_sysroot: Succeeded
NOTE: recipe lz4-1_1.12.0-r0: task do_package: Succeeded
NOTE: Running task 1262 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_packagedata)
NOTE: recipe lz4-1_1.12.0-r0: task do_packagedata: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_packagedata: Succeeded
NOTE: Running task 1263 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_create_spdx)
NOTE: Running task 1264 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_package_write_ipk)
NOTE: Running task 1265 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_package_write_deb)
NOTE: Running task 1266 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_package_write_rpm)
NOTE: Running task 1267 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_package_qa)
NOTE: recipe lz4-1_1.12.0-r0: task do_create_spdx: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_package_write_ipk: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_package_write_deb: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_package_write_rpm: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_package_qa: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_create_spdx: Succeeded
NOTE: Running task 1268 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_create_package_spdx)
NOTE: recipe lz4-1_1.12.0-r0: task do_create_package_spdx: Started
NOTE: recipe lz4-1_1.12.0-r0: task do_package_write_ipk: Succeeded
NOTE: recipe lz4-1_1.12.0-r0: task do_package_qa: Succeeded
NOTE: recipe lz4-1_1.12.0-r0: task do_create_package_spdx: Succeeded
NOTE: recipe lz4-1_1.12.0-r0: task do_package_write_rpm: Succeeded
NOTE: recipe lz4-1_1.12.0-r0: task do_package_write_deb: Succeeded
NOTE: Running noexec task 1269 of 1269 (/srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-support/lz4/lz4_1.12.0.bb:do_build)
NOTE: Tasks Summary: Attempted 1269 tasks of which 1234 didn't need to be rerun and all succeeded.
NOTE: Writing buildhistory
NOTE: Writing buildhistory took: 1 seconds

Summary: There were 47 ERROR messages, returning a non-zero exit code.
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-src went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-dbg went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-base went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-staticdev went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-dev went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-doc went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-bs went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-ca went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-cs went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-da went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-de went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-dz went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-el went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-es went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-eu went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-fi went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-fr went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-gl went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-he went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-hu went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-id went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-it went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-ja went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-ka went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-kk went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-km went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-ko went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-nb went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-ne went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-nl went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-nn went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-pl went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-pt went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-pt-br went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-ro went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-ru went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-sk went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-sq went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-sv went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-tl went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-tr went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-uk went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-vi went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-zh-cn went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow-locale-zh-tw went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: QA Issue: Package version for package shadow went backwards which would break package feeds (from 0:4.21.1-r0 to 0:4.20.5-r0) [version-going-backwards]
ERROR: shadow-4.20.5-r0 do_packagedata_setscene: Fatal QA errors were found, failing task.

--===============8114062868417397218==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="lz4-changelog.txt"

v1.12.0
cli  : default blocks are linked, of 256 KB (`-B5 -BD`, was `-B7 -BI`) : earlier
output, less memory
cli  : automatic nb of compression threads leaves more cores to the system : 1 +
1/4 (was 1 + 1/8)
cli  : `--no-frame-crc` no longer skips block checksums on decompression (`--no-
crc` does)
cli  : `lz4 -t` tests every file argument, not only the first, by @immanuwell
cli  : symbolic link inputs are refused unless `-f` (like `gzip`) ; `-r` ignores
symlinks and Windows junctions
cli  : overwriting a regular file or symlink unlinks and recreates it instead of
truncating in place
cli  : `-r` opens files via directory descriptors ; output attributes applied
via fd without setuid bits
cli  : decompression opens the source before overwriting an existing
destination, by @immanuwell
cli  : `lz4 - file` no longer consumes piped `stdin` for the overwrite prompt,
by @immanuwell
cli  : `-r` on Windows now includes files without the archive attribute
cli  : `lz4 -d` no longer seeks on pipes for skippable frames (fixes Solaris
pipes), by @psumbera
fix  : `LZ4F_decompress()` linked-block corruption when `dst` immediately
follows internal buffer (jemalloc), reported by @othmanekn
fix  : in-place decompression margin too small since v1.11.0 : recompile with
enlarged `LZ4_DECOMPRESS_INPLACE_MARGIN()`, reported by @arshsmith1
fix  : in-place compression uses `memmove` for overlapping last literals, by
@Subhan1794
fix  : `LZ4_saveDictHC()` could corrupt subsequent blocks when truncating a
prefix with an attached dictionary
fix  : `LZ4_compress_destSize()` rare edge case on truncated matches (since
v1.11.0)
fix  : `LZ4_attach_dictionary()` and `LZ4_attach_HC_dictionary()` now replace
prior stream history as documented
fix  : HC streaming (`LZ4_saveDictHC()`, `LZ4_compress_HC_continue()`) handles
prefixes of 2 GB or more
fix  : 32-bit address-space bounds checks in compression and decompression near
4 GB and on malformed input
fix  : `lz4file` size/offset overflow checks and persistent write error
reporting, by @bro4all
fix  : `lz4 -l` starts worker threads on demand instead of one per core at once
(since v1.10.0)
fix  : multi-threaded `lz4 -d` writes output decoded before an error instead of
discarding it (since v1.10.0), reported by @akashdeshmukh-git
perf : faster dictionary decompression : up to 2x on small blocks, up to +45% on
linked-block frames
perf : faster linked-block streaming decompression (`LZ4F_decompress()`,
`lz4file`, `lz4 -d`) : up to +24%
perf : `lz4frame` lazy buffer allocation saves up to 8 MB/dctx and 4 MB/cctx ;
up to 12x faster fresh dctx, 3x fresh cctx
perf : faster streaming compression of 64 KB linked blocks
(`LZ4F_compressUpdate()`, `LZ4F_write()`) : +12-21%
perf : faster content checksums in gcc x86-64 builds without SSE4.1 (up to +133%
compression and decompression)
perf : faster `lz4 -d` and `lz4 -t` with content checksums via a dedicated
hashing thread (up to +39% on silesia)
perf : faster `lz4 -d` and `lz4 -t` on multiple, small, or concatenated frames
(up to 5x)
perf : lower `lz4 -d` latency on slow inputs : first block decoded as it arrives
(40 ms -> 3 ms at 1 Gb/s)
perf : faster multi-threaded compression with content checksums via a dedicated
hashing thread (up to +40%)
perf : multi-threaded 64/256 KB blocks use 512 KB jobs (was 1 MB) : half memory,
up to 1.9x faster (linked output changes)
perf : faster HC levels 3-12 (+2-13% x86-64, up to +28% on 4 KB zram pages by
@mwilczy ; L9-10 output changes)
perf : faster small-block HC compression (+7-79% on 0.5-4 KB blocks) and -124 KB
RSS on fresh states
api  : `LZ4F_setProgressiveDecoding()` (static) : `LZ4F_decompress()` outputs
the first block as it arrives
api  : `LZ4_decompress_incomplete()` (static) : decodes the beginning of a block
before the rest arrives
api  : `LZ4F_decompressOptions_t.skipChecksums` can skip block or content
checksums separately (`LZ4F_skipChecksums_t`)
api  : `LZ4F_getFrameInfo()` called with no input after a frame ends returns
that frame's parameters
api  : `LZ4F_decompress()` requires `LZ4F_resetDecompressionContext()` after an
error (`LZ4F_ERROR_decompressionState_needsReset`)
api  : `lz4frame` rejects invalid descriptor flags, partial `LZ4F_CustomMem`,
and blocks exceeding `contentSize` early
api  : `LZ4F_ErrorEnum` (replaces `LZ4F_errorCodes`, typedef kept) and
`LZ4F_encodeError()` (static)
api  : promoted to stable : `LZ4F_getBlockSize()`
build: `LZ4_FREESTANDING` now supports the frame decoder (see `lib/README.md`),
requested by @paulmenzel
build: `LZ4_STATIC_LINKING_ONLY_DISABLE_MEMORY_ALLOCATION` returns `NULL` (with
warning) and avoids `malloc()` in `lz4frame`/`lz4file`
build: `LZ4_STATIC_LINKING_ONLY_DISABLE_DECOMPRESS_FAST` compiles out deprecated
`LZ4_decompress_fast*()` (static linking), by @Amsamms
build: Windows ARM64 CI and release package, by @Harishmcw
build: OS400 build regression fixed (since v1.11.0), reported by @jonrumsey
build: cmake minimum version raised to 3.10 (was 3.5), MinGW-w64 fixes by
@MehdiChinoune

--===============8114062868417397218==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/lz4/lz4-dbg: PKGSIZE changed from 6128072 to 7507480 (+23%)
packages/x86-64-v3-poky-linux/lz4/lz4-ptest: PKGSIZE changed from 692658 to 917938 (+33%)
packages/x86-64-v3-poky-linux/lz4/lz4-src: PKGSIZE changed from 1273149 to 1534808 (+21%)
packages/x86-64-v3-poky-linux/lz4/lz4: FILELIST: removed "/usr/lib/liblz4.so.1.11.1", added "/usr/lib/liblz4.so.1.12.0"
packages/x86-64-v3-poky-linux/lz4/lz4: PKGSIZE changed from 510065 to 616561 (+21%)
Changes to packages/x86-64-v3-poky-linux/lz4 (sysroot):
  /usr/lib/liblz4.so.1 changed symlink target from liblz4.so.1.11.1 to liblz4.so.1.12.0
  /usr/lib/liblz4.so changed symlink target from liblz4.so.1.11.1 to liblz4.so.1.12.0
  /usr/lib/liblz4.so.1.11.1 moved to /usr/lib/liblz4.so.1.12.0

--===============8114062868417397218==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-lz4-upgrade-1.11.1-1.12.0.patch"

RnJvbSA2OTY1YmQyNDQ0YzVlZDUxODI3ZGUyMzYyOTY2OTRlOThjYzE3YTRjIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgMjUgRGVjIDIwMjYgMDU6MzU6NTcgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
ejQ6IHVwZ3JhZGUgMS4xMS4xIC0+IDEuMTIuMAoKdjEuMTIuMApjbGkgIDogZGVmYXVsdCBibG9j
a3MgYXJlIGxpbmtlZCwgb2YgMjU2IEtCIChgLUI1IC1CRGAsIHdhcyBgLUI3IC1CSWApIDogZWFy
bGllcgpvdXRwdXQsIGxlc3MgbWVtb3J5CmNsaSAgOiBhdXRvbWF0aWMgbmIgb2YgY29tcHJlc3Np
b24gdGhyZWFkcyBsZWF2ZXMgbW9yZSBjb3JlcyB0byB0aGUgc3lzdGVtIDogMSArCjEvNCAod2Fz
IDEgKyAxLzgpCmNsaSAgOiBgLS1uby1mcmFtZS1jcmNgIG5vIGxvbmdlciBza2lwcyBibG9jayBj
aGVja3N1bXMgb24gZGVjb21wcmVzc2lvbiAoYC0tbm8tCmNyY2AgZG9lcykKY2xpICA6IGBsejQg
LXRgIHRlc3RzIGV2ZXJ5IGZpbGUgYXJndW1lbnQsIG5vdCBvbmx5IHRoZSBmaXJzdCwgYnkgQGlt
bWFudXdlbGwKY2xpICA6IHN5bWJvbGljIGxpbmsgaW5wdXRzIGFyZSByZWZ1c2VkIHVubGVzcyBg
LWZgIChsaWtlIGBnemlwYCkgOyBgLXJgIGlnbm9yZXMKc3ltbGlua3MgYW5kIFdpbmRvd3MganVu
Y3Rpb25zCmNsaSAgOiBvdmVyd3JpdGluZyBhIHJlZ3VsYXIgZmlsZSBvciBzeW1saW5rIHVubGlu
a3MgYW5kIHJlY3JlYXRlcyBpdCBpbnN0ZWFkIG9mCnRydW5jYXRpbmcgaW4gcGxhY2UKY2xpICA6
IGAtcmAgb3BlbnMgZmlsZXMgdmlhIGRpcmVjdG9yeSBkZXNjcmlwdG9ycyA7IG91dHB1dCBhdHRy
aWJ1dGVzIGFwcGxpZWQKdmlhIGZkIHdpdGhvdXQgc2V0dWlkIGJpdHMKY2xpICA6IGRlY29tcHJl
c3Npb24gb3BlbnMgdGhlIHNvdXJjZSBiZWZvcmUgb3ZlcndyaXRpbmcgYW4gZXhpc3RpbmcKZGVz
dGluYXRpb24sIGJ5IEBpbW1hbnV3ZWxsCmNsaSAgOiBgbHo0IC0gZmlsZWAgbm8gbG9uZ2VyIGNv
bnN1bWVzIHBpcGVkIGBzdGRpbmAgZm9yIHRoZSBvdmVyd3JpdGUgcHJvbXB0LApieSBAaW1tYW51
d2VsbApjbGkgIDogYC1yYCBvbiBXaW5kb3dzIG5vdyBpbmNsdWRlcyBmaWxlcyB3aXRob3V0IHRo
ZSBhcmNoaXZlIGF0dHJpYnV0ZQpjbGkgIDogYGx6NCAtZGAgbm8gbG9uZ2VyIHNlZWtzIG9uIHBp
cGVzIGZvciBza2lwcGFibGUgZnJhbWVzIChmaXhlcyBTb2xhcmlzCnBpcGVzKSwgYnkgQHBzdW1i
ZXJhCmZpeCAgOiBgTFo0Rl9kZWNvbXByZXNzKClgIGxpbmtlZC1ibG9jayBjb3JydXB0aW9uIHdo
ZW4gYGRzdGAgaW1tZWRpYXRlbHkKZm9sbG93cyBpbnRlcm5hbCBidWZmZXIgKGplbWFsbG9jKSwg
cmVwb3J0ZWQgYnkgQG90aG1hbmVrbgpmaXggIDogaW4tcGxhY2UgZGVjb21wcmVzc2lvbiBtYXJn
aW4gdG9vIHNtYWxsIHNpbmNlIHYxLjExLjAgOiByZWNvbXBpbGUgd2l0aAplbmxhcmdlZCBgTFo0
X0RFQ09NUFJFU1NfSU5QTEFDRV9NQVJHSU4oKWAsIHJlcG9ydGVkIGJ5IEBhcnNoc21pdGgxCmZp
eCAgOiBpbi1wbGFjZSBjb21wcmVzc2lvbiB1c2VzIGBtZW1tb3ZlYCBmb3Igb3ZlcmxhcHBpbmcg
bGFzdCBsaXRlcmFscywgYnkKQFN1YmhhbjE3OTQKZml4ICA6IGBMWjRfc2F2ZURpY3RIQygpYCBj
b3VsZCBjb3JydXB0IHN1YnNlcXVlbnQgYmxvY2tzIHdoZW4gdHJ1bmNhdGluZyBhCnByZWZpeCB3
aXRoIGFuIGF0dGFjaGVkIGRpY3Rpb25hcnkKZml4ICA6IGBMWjRfY29tcHJlc3NfZGVzdFNpemUo
KWAgcmFyZSBlZGdlIGNhc2Ugb24gdHJ1bmNhdGVkIG1hdGNoZXMgKHNpbmNlCnYxLjExLjApCmZp
eCAgOiBgTFo0X2F0dGFjaF9kaWN0aW9uYXJ5KClgIGFuZCBgTFo0X2F0dGFjaF9IQ19kaWN0aW9u
YXJ5KClgIG5vdyByZXBsYWNlCnByaW9yIHN0cmVhbSBoaXN0b3J5IGFzIGRvY3VtZW50ZWQKZml4
ICA6IEhDIHN0cmVhbWluZyAoYExaNF9zYXZlRGljdEhDKClgLCBgTFo0X2NvbXByZXNzX0hDX2Nv
bnRpbnVlKClgKSBoYW5kbGVzCnByZWZpeGVzIG9mIDIgR0Igb3IgbW9yZQpmaXggIDogMzItYml0
IGFkZHJlc3Mtc3BhY2UgYm91bmRzIGNoZWNrcyBpbiBjb21wcmVzc2lvbiBhbmQgZGVjb21wcmVz
c2lvbiBuZWFyCjQgR0IgYW5kIG9uIG1hbGZvcm1lZCBpbnB1dApmaXggIDogYGx6NGZpbGVgIHNp
emUvb2Zmc2V0IG92ZXJmbG93IGNoZWNrcyBhbmQgcGVyc2lzdGVudCB3cml0ZSBlcnJvcgpyZXBv
cnRpbmcsIGJ5IEBicm80YWxsCmZpeCAgOiBgbHo0IC1sYCBzdGFydHMgd29ya2VyIHRocmVhZHMg
b24gZGVtYW5kIGluc3RlYWQgb2Ygb25lIHBlciBjb3JlIGF0IG9uY2UKKHNpbmNlIHYxLjEwLjAp
CmZpeCAgOiBtdWx0aS10aHJlYWRlZCBgbHo0IC1kYCB3cml0ZXMgb3V0cHV0IGRlY29kZWQgYmVm
b3JlIGFuIGVycm9yIGluc3RlYWQgb2YKZGlzY2FyZGluZyBpdCAoc2luY2UgdjEuMTAuMCksIHJl
cG9ydGVkIGJ5IEBha2FzaGRlc2htdWtoLWdpdApwZXJmIDogZmFzdGVyIGRpY3Rpb25hcnkgZGVj
b21wcmVzc2lvbiA6IHVwIHRvIDJ4IG9uIHNtYWxsIGJsb2NrcywgdXAgdG8gKzQ1JSBvbgpsaW5r
ZWQtYmxvY2sgZnJhbWVzCnBlcmYgOiBmYXN0ZXIgbGlua2VkLWJsb2NrIHN0cmVhbWluZyBkZWNv
bXByZXNzaW9uIChgTFo0Rl9kZWNvbXByZXNzKClgLApgbHo0ZmlsZWAsIGBsejQgLWRgKSA6IHVw
IHRvICsyNCUKcGVyZiA6IGBsejRmcmFtZWAgbGF6eSBidWZmZXIgYWxsb2NhdGlvbiBzYXZlcyB1
cCB0byA4IE1CL2RjdHggYW5kIDQgTUIvY2N0eCA7CnVwIHRvIDEyeCBmYXN0ZXIgZnJlc2ggZGN0
eCwgM3ggZnJlc2ggY2N0eApwZXJmIDogZmFzdGVyIHN0cmVhbWluZyBjb21wcmVzc2lvbiBvZiA2
NCBLQiBsaW5rZWQgYmxvY2tzCihgTFo0Rl9jb21wcmVzc1VwZGF0ZSgpYCwgYExaNEZfd3JpdGUo
KWApIDogKzEyLTIxJQpwZXJmIDogZmFzdGVyIGNvbnRlbnQgY2hlY2tzdW1zIGluIGdjYyB4ODYt
NjQgYnVpbGRzIHdpdGhvdXQgU1NFNC4xICh1cCB0byArMTMzJQpjb21wcmVzc2lvbiBhbmQgZGVj
b21wcmVzc2lvbikKcGVyZiA6IGZhc3RlciBgbHo0IC1kYCBhbmQgYGx6NCAtdGAgd2l0aCBjb250
ZW50IGNoZWNrc3VtcyB2aWEgYSBkZWRpY2F0ZWQKaGFzaGluZyB0aHJlYWQgKHVwIHRvICszOSUg
b24gc2lsZXNpYSkKcGVyZiA6IGZhc3RlciBgbHo0IC1kYCBhbmQgYGx6NCAtdGAgb24gbXVsdGlw
bGUsIHNtYWxsLCBvciBjb25jYXRlbmF0ZWQgZnJhbWVzCih1cCB0byA1eCkKcGVyZiA6IGxvd2Vy
IGBsejQgLWRgIGxhdGVuY3kgb24gc2xvdyBpbnB1dHMgOiBmaXJzdCBibG9jayBkZWNvZGVkIGFz
IGl0IGFycml2ZXMKKDQwIG1zIC0+IDMgbXMgYXQgMSBHYi9zKQpwZXJmIDogZmFzdGVyIG11bHRp
LXRocmVhZGVkIGNvbXByZXNzaW9uIHdpdGggY29udGVudCBjaGVja3N1bXMgdmlhIGEgZGVkaWNh
dGVkCmhhc2hpbmcgdGhyZWFkICh1cCB0byArNDAlKQpwZXJmIDogbXVsdGktdGhyZWFkZWQgNjQv
MjU2IEtCIGJsb2NrcyB1c2UgNTEyIEtCIGpvYnMgKHdhcyAxIE1CKSA6IGhhbGYgbWVtb3J5LAp1
cCB0byAxLjl4IGZhc3RlciAobGlua2VkIG91dHB1dCBjaGFuZ2VzKQpwZXJmIDogZmFzdGVyIEhD
IGxldmVscyAzLTEyICgrMi0xMyUgeDg2LTY0LCB1cCB0byArMjglIG9uIDQgS0IgenJhbSBwYWdl
cyBieQpAbXdpbGN6eSA7IEw5LTEwIG91dHB1dCBjaGFuZ2VzKQpwZXJmIDogZmFzdGVyIHNtYWxs
LWJsb2NrIEhDIGNvbXByZXNzaW9uICgrNy03OSUgb24gMC41LTQgS0IgYmxvY2tzKSBhbmQgLTEy
NCBLQgpSU1Mgb24gZnJlc2ggc3RhdGVzCmFwaSAgOiBgTFo0Rl9zZXRQcm9ncmVzc2l2ZURlY29k
aW5nKClgIChzdGF0aWMpIDogYExaNEZfZGVjb21wcmVzcygpYCBvdXRwdXRzCnRoZSBmaXJzdCBi
bG9jayBhcyBpdCBhcnJpdmVzCmFwaSAgOiBgTFo0X2RlY29tcHJlc3NfaW5jb21wbGV0ZSgpYCAo
c3RhdGljKSA6IGRlY29kZXMgdGhlIGJlZ2lubmluZyBvZiBhIGJsb2NrCmJlZm9yZSB0aGUgcmVz
dCBhcnJpdmVzCmFwaSAgOiBgTFo0Rl9kZWNvbXByZXNzT3B0aW9uc190LnNraXBDaGVja3N1bXNg
IGNhbiBza2lwIGJsb2NrIG9yIGNvbnRlbnQKY2hlY2tzdW1zIHNlcGFyYXRlbHkgKGBMWjRGX3Nr
aXBDaGVja3N1bXNfdGApCmFwaSAgOiBgTFo0Rl9nZXRGcmFtZUluZm8oKWAgY2FsbGVkIHdpdGgg
bm8gaW5wdXQgYWZ0ZXIgYSBmcmFtZSBlbmRzIHJldHVybnMKdGhhdCBmcmFtZSdzIHBhcmFtZXRl
cnMKYXBpICA6IGBMWjRGX2RlY29tcHJlc3MoKWAgcmVxdWlyZXMgYExaNEZfcmVzZXREZWNvbXBy
ZXNzaW9uQ29udGV4dCgpYCBhZnRlciBhbgplcnJvciAoYExaNEZfRVJST1JfZGVjb21wcmVzc2lv
blN0YXRlX25lZWRzUmVzZXRgKQphcGkgIDogYGx6NGZyYW1lYCByZWplY3RzIGludmFsaWQgZGVz
Y3JpcHRvciBmbGFncywgcGFydGlhbCBgTFo0Rl9DdXN0b21NZW1gLAphbmQgYmxvY2tzIGV4Y2Vl
ZGluZyBgY29udGVudFNpemVgIGVhcmx5CmFwaSAgOiBgTFo0Rl9FcnJvckVudW1gIChyZXBsYWNl
cyBgTFo0Rl9lcnJvckNvZGVzYCwgdHlwZWRlZiBrZXB0KSBhbmQKYExaNEZfZW5jb2RlRXJyb3Io
KWAgKHN0YXRpYykKYXBpICA6IHByb21vdGVkIHRvIHN0YWJsZSA6IGBMWjRGX2dldEJsb2NrU2l6
ZSgpYApidWlsZDogYExaNF9GUkVFU1RBTkRJTkdgIG5vdyBzdXBwb3J0cyB0aGUgZnJhbWUgZGVj
b2RlciAoc2VlIGBsaWIvUkVBRE1FLm1kYCksCnJlcXVlc3RlZCBieSBAcGF1bG1lbnplbApidWls
ZDogYExaNF9TVEFUSUNfTElOS0lOR19PTkxZX0RJU0FCTEVfTUVNT1JZX0FMTE9DQVRJT05gIHJl
dHVybnMgYE5VTExgICh3aXRoCndhcm5pbmcpIGFuZCBhdm9pZHMgYG1hbGxvYygpYCBpbiBgbHo0
ZnJhbWVgL2BsejRmaWxlYApidWlsZDogYExaNF9TVEFUSUNfTElOS0lOR19PTkxZX0RJU0FCTEVf
REVDT01QUkVTU19GQVNUYCBjb21waWxlcyBvdXQgZGVwcmVjYXRlZApgTFo0X2RlY29tcHJlc3Nf
ZmFzdCooKWAgKHN0YXRpYyBsaW5raW5nKSwgYnkgQEFtc2FtbXMKYnVpbGQ6IFdpbmRvd3MgQVJN
NjQgQ0kgYW5kIHJlbGVhc2UgcGFja2FnZSwgYnkgQEhhcmlzaG1jdwpidWlsZDogT1M0MDAgYnVp
bGQgcmVncmVzc2lvbiBmaXhlZCAoc2luY2UgdjEuMTEuMCksIHJlcG9ydGVkIGJ5IEBqb25ydW1z
ZXkKYnVpbGQ6IGNtYWtlIG1pbmltdW0gdmVyc2lvbiByYWlzZWQgdG8gMy4xMCAod2FzIDMuNSks
IE1pbkdXLXc2NCBmaXgKCltDaGFuZ2Vsb2cgdHJ1bmNhdGVkIGFzIGl0IGV4Y2VlZHMgNTAwMCBj
aGFyYWN0ZXJzOwp0aGUgZnVsbCBjaGFuZ2Vsb2cgY2FuIGJlIGZvdW5kIGluIGFuIGF0dGFjaG1l
bnQgdG8gdGhlIEFVSCBlbWFpbF0KLS0tCiAuLi4vbHo0L3tsejRfMS4xMS4xLmJiID0+IGx6NF8x
LjEyLjAuYmJ9ICAgICAgfCAyNyArKysrKysrKysrKysrKysrKy0tCiAxIGZpbGUgY2hhbmdlZCwg
MjUgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtc3Vw
cG9ydC9sejQve2x6NF8xLjExLjEuYmIgPT4gbHo0XzEuMTIuMC5iYn0gKDU4JSkKCmRpZmYgLS1n
aXQgYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9sejQvbHo0XzEuMTEuMS5iYiBiL21ldGEvcmVjaXBl
cy1zdXBwb3J0L2x6NC9sejRfMS4xMi4wLmJiCnNpbWlsYXJpdHkgaW5kZXggNTglCnJlbmFtZSBm
cm9tIG1ldGEvcmVjaXBlcy1zdXBwb3J0L2x6NC9sejRfMS4xMS4xLmJiCnJlbmFtZSB0byBtZXRh
L3JlY2lwZXMtc3VwcG9ydC9sejQvbHo0XzEuMTIuMC5iYgppbmRleCA0N2ZhNTExN2YyLi4wNzk4
YWYxNGIzIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9sejQvbHo0XzEuMTEuMS5i
YgorKysgYi9tZXRhL3JlY2lwZXMtc3VwcG9ydC9sejQvbHo0XzEuMTIuMC5iYgpAQCAtMSwxNiAr
MSwzOSBAQAorIyBGSVhNRTogdGhlIExJQ19GSUxFU19DSEtTVU0gdmFsdWVzIGhhdmUgYmVlbiB1
cGRhdGVkIGJ5ICdkZXZ0b29sIHVwZ3JhZGUnLgorIyBUaGUgZm9sbG93aW5nIGlzIHRoZSBkaWZm
ZXJlbmNlIGJldHdlZW4gdGhlIG9sZCBhbmQgdGhlIG5ldyBsaWNlbnNlIHRleHQuCisjIFBsZWFz
ZSB1cGRhdGUgdGhlIExJQ0VOU0UgdmFsdWUgaWYgbmVlZGVkLCBhbmQgc3VtbWFyaXplIHRoZSBj
aGFuZ2VzIGluCisjIHRoZSBjb21taXQgbWVzc2FnZSB2aWEgJ0xpY2Vuc2UtVXBkYXRlOicgdGFn
LgorIyAoZXhhbXBsZTogJ0xpY2Vuc2UtVXBkYXRlOiBjb3B5cmlnaHQgeWVhcnMgdXBkYXRlZC4n
KQorIworIyBUaGUgY2hhbmdlczoKKyMKKyMgLS0tIHByb2dyYW1zL0NPUFlJTkcKKyMgKysrIHBy
b2dyYW1zL0NPUFlJTkcKKyMgQEAgLTgsOCArOCw3IEBACisjICBHTlUgR0VORVJBTCBQVUJMSUMg
TElDRU5TRQorIyAgVmVyc2lvbiAyLCBKdW5lIDE5OTEKKyMgIAorIyAtQ29weXJpZ2h0IChDKSAx
OTg5LCAxOTkxIEZyZWUgU29mdHdhcmUgRm91bmRhdGlvbiwgSW5jLgorIyAtNTEgRnJhbmtsaW4g
U3RyZWV0LCBGaWZ0aCBGbG9vciwgQm9zdG9uLCBNQSAwMjExMC0xMzAxLCBVU0EKKyMgK0NvcHly
aWdodCAoQykgMTk4OSwgMTk5MSBGcmVlIFNvZnR3YXJlIEZvdW5kYXRpb24sIEluYy4sIDxodHRw
czovL2ZzZi5vcmcvPgorIyAgCisjICBFdmVyeW9uZSBpcyBwZXJtaXR0ZWQgdG8gY29weSBhbmQg
ZGlzdHJpYnV0ZSB2ZXJiYXRpbSBjb3BpZXMgb2YgdGhpcyBsaWNlbnNlIGRvY3VtZW50LCBidXQg
Y2hhbmdpbmcgaXQgaXMgbm90IGFsbG93ZWQuCisjICAKKyMgCisjCisKIFNVTU1BUlkgPSAiRXh0
cmVtZWx5IEZhc3QgQ29tcHJlc3Npb24gYWxnb3JpdGhtIgogREVTQ1JJUFRJT04gPSAiTFo0IGlz
IGEgdmVyeSBmYXN0IGxvc3NsZXNzIGNvbXByZXNzaW9uIGFsZ29yaXRobSwgcHJvdmlkaW5nIGNv
bXByZXNzaW9uIHNwZWVkIGF0IDQwMCBNQi9zIHBlciBjb3JlLCBzY2FsYWJsZSB3aXRoIG11bHRp
LWNvcmVzIENQVS4gSXQgYWxzbyBmZWF0dXJlcyBhbiBleHRyZW1lbHkgZmFzdCBkZWNvZGVyLCB3
aXRoIHNwZWVkIGluIG11bHRpcGxlIEdCL3MgcGVyIGNvcmUsIHR5cGljYWxseSByZWFjaGluZyBS
QU0gc3BlZWQgbGltaXRzIG9uIG11bHRpLWNvcmUgc3lzdGVtcy4iCiBIT01FUEFHRSA9ICJodHRw
czovL2dpdGh1Yi5jb20vbHo0L2x6NCIKIAogTElDRU5TRSA9ICJCU0QtMi1DbGF1c2UgT1IgR1BM
LTIuMC1vci1sYXRlciIKIExJQ19GSUxFU19DSEtTVU0gPSAiZmlsZTovL2xpYi9MSUNFTlNFO21k
NT01Y2Q1Zjg1MWI1MmVjODMyYjEwZWVkYjNmMDFmODg1YSBcCi0gICAgICAgICAgICAgICAgICAg
IGZpbGU6Ly9wcm9ncmFtcy9DT1BZSU5HO21kNT00OTJkYWY0NDdkNmRiMGU1ZWIzNDRhNzkyMmU3
ZWMyNSBcCisgICAgICAgICAgICAgICAgICAgIGZpbGU6Ly9wcm9ncmFtcy9DT1BZSU5HO21kNT0y
MzQzNTMwNWNkYTA1NmNlNDcwYzYzM2EzZGE0MmQzYiBcCiAgICAgICAgICAgICAgICAgICAgIGZp
bGU6Ly9MSUNFTlNFO21kNT1jMTExYzQ3ZTMwMWMyZmZlODc3NjcyOWI0MGI0NDQ3NyBcCiAgICAg
ICAgICAgICAgICAgICAgICIKIAogUEUgPSAiMSIKIAotU1JDUkVWID0gImFhNDY0N2ZhZDU3NWQw
MWE4NzRhYWFhZGNkYmU4ZTZhNDBlMDcyZjUiCitTUkNSRVYgPSAiMzZmMzZkMGYzZTU5NjY4OTM2
ZGEzZDJiM2E0OGU4NWNkMTYxMzA2MiIKIAogU1JDX1VSSSA9ICJnaXQ6Ly9naXRodWIuY29tL2x6
NC9sejQuZ2l0O2JyYW5jaD1yZWxlYXNlO3Byb3RvY29sPWh0dHBzO3RhZz12JHtQVn0gXAogICAg
ICAgICAgICBmaWxlOi8vcnVuLXB0ZXN0IFwKLS0gCjIuNDcuMQoK

--===============8114062868417397218==--
