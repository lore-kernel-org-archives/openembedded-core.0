Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4173.1798540832776315887
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 02:40:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=thGKVcLk;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=1HuQ/TZy;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a2c1632cc9-3ca67617-5937-4af7-826c-9ed0a8b2257d-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798540832;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=AQmZiKnpRst+/D+Oy1mIutceXfU0/iPTJX+xrk7xhy8=;
	b=thGKVcLkCqN2MBcpv7aWjzM1aqnS1QNAUcMG+oS9a25S6Y+RWe+DfOJSHHFd4/t3
	TH6kE0eveXnX/sd5Soj32Oa2hclFyYYD87AmEuw1BfYn5P3VHlPHXhWZZ1bi5ogmZQg
	/c03BvK3LMVMrofAcX+d2V9sEE7q6sxkgFRhp/W8=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798540832;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=AQmZiKnpRst+/D+Oy1mIutceXfU0/iPTJX+xrk7xhy8=;
	b=1HuQ/TZyKB5RY/xobm018+E5LigZDxfh8ivTirQlO9xOXK5Nxb6t3lEzGTKjxazP
	G6x+4w5Fl9w1k2j7iBLz39iNsvXz1WIaFFEQl2fDKkwjQjlimPPvxLEfFLU7cGsBq7z
	NntVKlV86TSOwAtInszIl/Ps18QuPhOjQk/TylJk=
Content-Type: multipart/mixed; boundary="===============2773776515142454566=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Sumanth Gavini <sumanth.gavini@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] rsync: upgrading to 3.5.3 SUCCEEDED
Message-ID: <010101a2c1632cc9-3ca67617-5937-4af7-826c-9ed0a8b2257d-000000@us-west-2.amazonses.com>
Date: Tue, 29 Dec 2026 10:40:31 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.29-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 10:40:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253795

--===============2773776515142454566==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *rsync* to *3.5.3* has Succeeded.

Next steps:
    - apply the patch: git am 0001-rsync-upgrade-3.5.2-3.5.3.patch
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
From 86f4481919194b4b9be42aa40798304a13705297 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 29 Dec 2026 10:40:24 +0000
Subject: [PATCH] rsync: upgrade 3.5.2 -> 3.5.3

# NEWS for rsync 3.5.3 (29 Dec 2026)
## Changes in this version:

### SECURITY FIXES:
- CVE-2026-155834 (MEDIUM): A daemon user could skip their own `deny` or `ro`
  rule in `auth users` by changing the case of their username. Rsync matches
  usernames exactly but the system's account lookup may ignore case. With
  `alice:deny, @staff`, logging in as `ALICE` with the password for `@staff`
  was accepted. A username which differs from the account's own spelling is now
  refused when an `@group` rule is reached. Reported by Christopher Meng
  (cicku).
- CVE-2026-155835 (MEDIUM): Daemon `@group` rules could check the groups of the
  wrong account when accounts share a UID. A user could gain access given to
  the other account or skip a `deny` or `ro` rule for their own group. Groups
  are now looked up by the username which logged in. Reported by Zinan Wei
  (weizn11).
- Refused a daemon login when the group lookup for a real account fails instead
  of skipping the `@group` rule and continuing to a later one.

### BUG FIXES:
- Treated unsupported no-follow symlink chmod operations as skipped rather than
  transfer failures. This restores symlink copies from systems which preserve
  non-default symlink modes to receivers which cannot set them.
- Preserved fake-super access and default ACL records during the xattr deletion
  pass. ACL records remain owned by `--acls` rather than being removed by
  `--xattrs`.
- Fixed `--copy-as` with a numeric user ID so supplementary groups are
  initialised for the resolved account name.
- Preserved known-name operations beneath searchable but unreadable directories
  on macOS. Native configuration now proves lookup, creation,
  permission-revocation and no-follow behaviour before selecting a traversal
  descriptor. Unverified targets fail closed instead of using raceable paths.
- Rejected config and filter files after read or stream setup errors instead
  of accepting partial contents. MOTD and `--early-input` reads now stop on
  I/O errors instead of looping; interrupted reads retain their data.
- Fixed an out-of-bounds read while reporting an incomplete daemon config
  section header.
- Preserved sender file-open errors when closing a held directory descriptor
  during `--copy-links` transfers.
- Changed to `/` immediately after a module chroot, before selecting an inner
  module directory. A failed working-directory reset aborts the connection.
- Preserved existing destination data when `--append` or `--append-verify` is
  combined with `--sparse`. A resumed transfer could replace the existing
  prefix with a hole.
- Refused an `--inplace` update when its `--backup` copy cannot be completely
  written, given its xattrs or closed. The only copy of the old data could
  previously be overwritten after the backup had failed.
- Returned exit code 23 when an update is discarded because its backup or its
  `--delay-updates` staging directory could not be created. The old file was
  kept but the run could report success.
- Reported `--delete-delay` failures which leave queued deletions undone.
  Without incremental recursion a failed queue falls back to
  `--delete-after`.
- Reported read errors on `--files-from` input instead of treating the names
  read so far as the complete list.
- Returned exit code 23 rather than 24 when a transfer error and a vanished
  source file occur in the same run.
- Returned exit code 23 from `--read-batch` when a file fails verification and
  the batch has no resend for it. The run could hang or, without incremental
  recursion, report success (#1248).
- Kept unwritten data in order after a failed buffered write so a later flush
  cannot repeat or skip part of a file.
- Fixed hangs with `--hard-links` after a source file cannot be opened, a
  transfer fails or an `--inplace` backup fails.
- Finished hard-linked files which are still being sent before ending a transfer
  without incremental recursion. A file which could not be opened or had to be
  sent again could end the run with a protocol error.
- Sent a hard-linked file again when its data failed verification and other
  members of the group were waiting for it. Previously it kept the wrong data
  and the other members were missing while the run reported success or hung.
- Continued with later sources after a source directory disappears during a
  transfer. Everything after it was skipped before.
- Preserved directories and their requested attributes in `--backup-dir` when
  removing them during a deletion pass. The original directory is left in place
  if its backup fails.
- Tolerated a refused permission change when neither `--perms` nor
  `--executability` was requested. This restores copies to filesystems which
  reject chmod.
- Skipped Solaris doors and event ports and BSD whiteouts instead of aborting
  the transfer with an invalid file mode error (#1143).
- Restored transfers to Android shared storage, where a parent directory can
  be opened but not inspected. These have failed since 3.5

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 ...-prototypes-to-function-declarations.patch | 20 +++++++++----------
 .../rsync/files/determism.patch               |  4 ++--
 .../rsync/files/makefile-no-rebuild.patch     |  6 +++---
 .../rsync/{rsync_3.5.2.bb => rsync_3.5.3.bb}  |  2 +-
 4 files changed, 16 insertions(+), 16 deletions(-)
 rename meta/recipes-devtools/rsync/{rsync_3.5.2.bb => rsync_3.5.3.bb} (97%)

diff --git a/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-function-declarations.patch b/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-function-declarations.patch
index 9f271fa6e2..c4dfd5a032 100644
--- a/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-function-declarations.patch
+++ b/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-function-declarations.patch
@@ -1,4 +1,4 @@
-From 5db6185e95929b7edc665b5f029ffd6a6f900eb3 Mon Sep 17 00:00:00 2001
+From 403f3608b0b41c920bf574064330e7b3757c5c61 Mon Sep 17 00:00:00 2001
 From: Khem Raj <raj.khem@gmail.com>
 Date: Mon, 29 Aug 2022 19:53:28 -0700
 Subject: [PATCH] Add missing prototypes to function declarations
@@ -24,10 +24,10 @@ Signed-off-by: Archana Polampalli <archana.polampalli@windriver.com>
  4 files changed, 4 insertions(+), 4 deletions(-)
 
 diff --git a/checksum.c b/checksum.c
-index 4c91c2b..b3635a0 100644
+index 4db09a0..424871c 100644
 --- a/checksum.c
 +++ b/checksum.c
-@@ -796,7 +796,7 @@ static void verify_digest(struct name_num_item *nni, BOOL check_auth_list)
+@@ -884,7 +884,7 @@ static void verify_digest(struct name_num_item *nni, BOOL check_auth_list)
  }
  #endif
  
@@ -37,7 +37,7 @@ index 4c91c2b..b3635a0 100644
  #if defined SUPPORT_XXH3 || defined USE_OPENSSL
  	struct name_num_item *nni;
 diff --git a/exclude.c b/exclude.c
-index 7476f6a..b939a0c 100644
+index a7d027d..e0d00de 100644
 --- a/exclude.c
 +++ b/exclude.c
 @@ -460,7 +460,7 @@ void implied_include_partial_string(const char *s_start, const char *s_end)
@@ -50,11 +50,11 @@ index 7476f6a..b939a0c 100644
  	if (partial_string_buf) {
  		if (partial_string_len)
 diff --git a/log.c b/log.c
-index bf30df9..7da831b 100644
+index a875353..f6f963b 100644
 --- a/log.c
 +++ b/log.c
-@@ -147,7 +147,7 @@ static void logit(int priority, const char *buf)
- 	}
+@@ -203,7 +203,7 @@ static void logit(int priority, const char *buf, size_t len)
+ 	flush_log_stream(logfile_fp);
  }
  
 -static void syslog_init()
@@ -63,10 +63,10 @@ index bf30df9..7da831b 100644
  	int options = LOG_PID;
  
 diff --git a/main.c b/main.c
-index 63c35a1..2d0c165 100644
+index 4c697bb..4822c13 100644
 --- a/main.c
 +++ b/main.c
-@@ -250,7 +250,7 @@ void read_del_stats(int f)
+@@ -272,7 +272,7 @@ void read_del_stats(int f)
  	stats.deleted_files += stats.deleted_specials = read_varint_bounded(f, 0, MAX_WIRE_DEL_STAT, "deleted_specials");
  }
  
@@ -74,4 +74,4 @@ index 63c35a1..2d0c165 100644
 +static void become_copy_as_user(void)
  {
  	char *gname;
- 	uid_t uid;
+ 	const struct passwd *pw = NULL;
diff --git a/meta/recipes-devtools/rsync/files/determism.patch b/meta/recipes-devtools/rsync/files/determism.patch
index 8883f9ffab..e76dce02cd 100644
--- a/meta/recipes-devtools/rsync/files/determism.patch
+++ b/meta/recipes-devtools/rsync/files/determism.patch
@@ -1,4 +1,4 @@
-From 637d3e6dd6414c89b3a0e96eccbb8b37d179acec Mon Sep 17 00:00:00 2001
+From 59192fd374bfe0739a6354aaa3cfa985c56e63dd Mon Sep 17 00:00:00 2001
 From: Richard Purdie <richard.purdie@linuxfoundation.org>
 Date: Sun, 21 Feb 2021 09:45:48 +0000
 Subject: [PATCH] rsync: Fix a file sorting determinism issue
@@ -25,7 +25,7 @@ https://github.com/WayneD/rsync/commit/d3085f7add38a5cf833a0b31cb0637ff46c80f8d
  1 file changed, 5 insertions(+)
 
 diff --git a/Makefile.in b/Makefile.in
-index 9de687e..44a8ee6 100644
+index 3f90b2b..9de0656 100644
 --- a/Makefile.in
 +++ b/Makefile.in
 @@ -28,6 +28,11 @@ MKDIR_P=@MKDIR_P@
diff --git a/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch b/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
index 4734f2c7c4..d6447ea3c7 100644
--- a/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
+++ b/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
@@ -1,4 +1,4 @@
-From 79b3194efff7e55ae9d0fadc40d45bec4bd37ea7 Mon Sep 17 00:00:00 2001
+From 5c06371c5d7013bcc6e8bbd68ba7111cd9d3f517 Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@intel.com>
 Date: Tue, 12 Apr 2016 15:51:54 +0100
 Subject: [PATCH] rsync: remove upstream's rebuild logic
@@ -13,10 +13,10 @@ Signed-off-by: Ross Burton <ross.burton@intel.com>
  1 file changed, 54 deletions(-)
 
 diff --git a/Makefile.in b/Makefile.in
-index 3a5d509..9de687e 100644
+index 3d48614..3f90b2b 100644
 --- a/Makefile.in
 +++ b/Makefile.in
-@@ -306,60 +306,6 @@ conf: configure.sh config.h.in
+@@ -345,60 +345,6 @@ conf: configure.sh config.h.in
  .PHONY: gen
  gen: conf proto.h man git-version.h
  
diff --git a/meta/recipes-devtools/rsync/rsync_3.5.2.bb b/meta/recipes-devtools/rsync/rsync_3.5.3.bb
similarity index 97%
rename from meta/recipes-devtools/rsync/rsync_3.5.2.bb
rename to meta/recipes-devtools/rsync/rsync_3.5.3.bb
index 299b444898..2b7c584b8b 100644
--- a/meta/recipes-devtools/rsync/rsync_3.5.2.bb
+++ b/meta/recipes-devtools/rsync/rsync_3.5.3.bb
@@ -16,7 +16,7 @@ SRC_URI = "https://download.samba.org/pub/${BPN}/src/${BP}.tar.gz \
            file://determism.patch \
            file://0001-Add-missing-prototypes-to-function-declarations.patch \
            "
-SRC_URI[sha256sum] = "a10d591825251e070f74c98df3daad195def4ed81b4a2de16169026aea33f6c8"
+SRC_URI[sha256sum] = "5e7bf581746e89bceb8f07ee0737e8e507ce8502a939354a24da1411c4dc8446"
 
 # Out-of-tree builds don't install the documentation currently
 # https://github.com/RsyncProject/rsync/issues/846
-- 
2.47.1


--===============2773776515142454566==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/rsync: PKGV changed from 3.5.2 [default] to 3.5.3 [default]
packages/x86-64-v3-poky-linux/rsync: SRC_URI changed from "https://download.samba.org/pub/rsync/src/rsync-3.5.2.tar.gz file://rsyncd.conf file://makefile-no-rebuild.patch file://determism.patch file://0001-Add-missing-prototypes-to-function-declarations.patch" to "https://download.samba.org/pub/rsync/src/rsync-3.5.3.tar.gz file://rsyncd.conf file://makefile-no-rebuild.patch file://determism.patch file://0001-Add-missing-prototypes-to-function-declarations.patch"
packages/x86-64-v3-poky-linux/rsync: PV changed from "3.5.2" to "3.5.3"
packages/x86-64-v3-poky-linux/rsync/rsync-dbg: PKGV changed from 3.5.2 [default] to 3.5.3 [default]
packages/x86-64-v3-poky-linux/rsync/rsync-dbg: PV changed from "3.5.2" to "3.5.3"
packages/x86-64-v3-poky-linux/rsync/rsync-dbg: PKGSIZE changed from 1697792 to 1909568 (+12%)
packages/x86-64-v3-poky-linux/rsync/rsync-dev: PKGV changed from 3.5.2 [default] to 3.5.3 [default]
packages/x86-64-v3-poky-linux/rsync/rsync-dev: PV changed from "3.5.2" to "3.5.3"
packages/x86-64-v3-poky-linux/rsync/rsync-doc: PKGV changed from 3.5.2 [default] to 3.5.3 [default]
packages/x86-64-v3-poky-linux/rsync/rsync-doc: PV changed from "3.5.2" to "3.5.3"
packages/x86-64-v3-poky-linux/rsync/rsync-doc: PKGSIZE changed from 332684 to 360818 (+8%)
packages/x86-64-v3-poky-linux/rsync/rsync-locale: PKGV changed from 3.5.2 [default] to 3.5.3 [default]
packages/x86-64-v3-poky-linux/rsync/rsync-locale: PV changed from "3.5.2" to "3.5.3"
packages/x86-64-v3-poky-linux/rsync/rsync-src: PKGV changed from 3.5.2 [default] to 3.5.3 [default]
packages/x86-64-v3-poky-linux/rsync/rsync-src: FILELIST: directory renamed /usr/src/debug/rsync/3.5.2 -> /usr/src/debug/rsync/3.5.3, removed "/usr/src/debug/rsync/3.5.2/lib/pool_alloc.h /usr/src/debug/rsync/3.5.2/lib/compat.c /usr/src/debug/rsync/3.5.2/lib/md5.c /usr/src/debug/rsync/3.5.2/lib/sysacls.h /usr/src/debug/rsync/3.5.2/lib/mdfour.c /usr/src/debug/rsync/3.5.2/lib/pool_alloc.c /usr/src/debug/rsync/3.5.2/lib/wildmatch.c /usr/src/debug/rsync/3.5.2/lib/wildmatch.h /usr/src/debug/rsync/3.5.2/lib/sysacls.c /usr/src/debug/rsync/3.5.2/lib/acl.c /usr/src/debug/rsync/3.5.2/lib/permstring.c /usr/src/debug/rsync/3.5.2/lib/sysxattrs.h /usr/src/debug/rsync/3.5.2/lib/mdigest.h /usr/src/debug/rsync/3.5.2/lib/sysxattrs.c /usr/src/debug/rsync/3.5.2/lib/permstring.h /usr/src/debug/rsync/3.5.2/lib/acl.h /usr/src/debug/rsync/3.5.2/lib/snprintf.c", added "/usr/src/debug/rsync/3.5.3/lib/permstring.c /usr/src/debug/rsync/3.5.3/lib/permstring.h /usr/src/debug/rsync/3.5.3/lib/snprintf.c /usr/src/debu
 g/rsync/3.5.3/lib/wildmatch.h /usr/src/debug/rsync/3.5.3/lib/md5.c /usr/src/debug/rsync/3.5.3/lib/wildmatch.c /usr/src/debug/rsync/3.5.3/lib/mdigest.h /usr/src/debug/rsync/3.5.3/lib/compat.c /usr/src/debug/rsync/3.5.3/lib/mdfour.c /usr/src/debug/rsync/3.5.3/lib/sysxattrs.h /usr/src/debug/rsync/3.5.3/lib/sysxattrs.c /usr/src/debug/rsync/3.5.3/lib/pool_alloc.h /usr/src/debug/rsync/3.5.3/lib/sysacls.h /usr/src/debug/rsync/3.5.3/lib/pool_alloc.c /usr/src/debug/rsync/3.5.3/lib/sysacls.c /usr/src/debug/rsync/3.5.3/lib/basis-ticket.c /usr/src/debug/rsync/3.5.3/lib/acl.c /usr/src/debug/rsync/3.5.3/lib/fuzzy-tree.c /usr/src/debug/rsync/3.5.3/lib/acl.h"
packages/x86-64-v3-poky-linux/rsync/rsync-src: PV changed from "3.5.2" to "3.5.3"
packages/x86-64-v3-poky-linux/rsync/rsync-src: PKGSIZE changed from 1619571 to 1787208 (+10%)
packages/x86-64-v3-poky-linux/rsync/rsync-staticdev: PKGV changed from 3.5.2 [default] to 3.5.3 [default]
packages/x86-64-v3-poky-linux/rsync/rsync-staticdev: PV changed from "3.5.2" to "3.5.3"
packages/x86-64-v3-poky-linux/rsync/rsync: PKGV changed from 3.5.2 [default] to 3.5.3 [default]
packages/x86-64-v3-poky-linux/rsync/rsync: PV changed from "3.5.2" to "3.5.3"
packages/x86-64-v3-poky-linux/rsync/rsync: PKGSIZE changed from 631205 to 715407 (+13%)

--===============2773776515142454566==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-rsync-upgrade-3.5.2-3.5.3.patch"

RnJvbSA4NmY0NDgxOTE5MTk0YjRiOWJlNDJhYTQwNzk4MzA0YTEzNzA1Mjk3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMjkgRGVjIDIwMjYgMTA6NDA6MjQgKzAwMDAKU3ViamVjdDogW1BBVENIXSBy
c3luYzogdXBncmFkZSAzLjUuMiAtPiAzLjUuMwoKIyBORVdTIGZvciByc3luYyAzLjUuMyAoMjkg
RGVjIDIwMjYpCiMjIENoYW5nZXMgaW4gdGhpcyB2ZXJzaW9uOgoKIyMjIFNFQ1VSSVRZIEZJWEVT
OgotIENWRS0yMDI2LTE1NTgzNCAoTUVESVVNKTogQSBkYWVtb24gdXNlciBjb3VsZCBza2lwIHRo
ZWlyIG93biBgZGVueWAgb3IgYHJvYAogIHJ1bGUgaW4gYGF1dGggdXNlcnNgIGJ5IGNoYW5naW5n
IHRoZSBjYXNlIG9mIHRoZWlyIHVzZXJuYW1lLiBSc3luYyBtYXRjaGVzCiAgdXNlcm5hbWVzIGV4
YWN0bHkgYnV0IHRoZSBzeXN0ZW0ncyBhY2NvdW50IGxvb2t1cCBtYXkgaWdub3JlIGNhc2UuIFdp
dGgKICBgYWxpY2U6ZGVueSwgQHN0YWZmYCwgbG9nZ2luZyBpbiBhcyBgQUxJQ0VgIHdpdGggdGhl
IHBhc3N3b3JkIGZvciBgQHN0YWZmYAogIHdhcyBhY2NlcHRlZC4gQSB1c2VybmFtZSB3aGljaCBk
aWZmZXJzIGZyb20gdGhlIGFjY291bnQncyBvd24gc3BlbGxpbmcgaXMgbm93CiAgcmVmdXNlZCB3
aGVuIGFuIGBAZ3JvdXBgIHJ1bGUgaXMgcmVhY2hlZC4gUmVwb3J0ZWQgYnkgQ2hyaXN0b3BoZXIg
TWVuZwogIChjaWNrdSkuCi0gQ1ZFLTIwMjYtMTU1ODM1IChNRURJVU0pOiBEYWVtb24gYEBncm91
cGAgcnVsZXMgY291bGQgY2hlY2sgdGhlIGdyb3VwcyBvZiB0aGUKICB3cm9uZyBhY2NvdW50IHdo
ZW4gYWNjb3VudHMgc2hhcmUgYSBVSUQuIEEgdXNlciBjb3VsZCBnYWluIGFjY2VzcyBnaXZlbiB0
bwogIHRoZSBvdGhlciBhY2NvdW50IG9yIHNraXAgYSBgZGVueWAgb3IgYHJvYCBydWxlIGZvciB0
aGVpciBvd24gZ3JvdXAuIEdyb3VwcwogIGFyZSBub3cgbG9va2VkIHVwIGJ5IHRoZSB1c2VybmFt
ZSB3aGljaCBsb2dnZWQgaW4uIFJlcG9ydGVkIGJ5IFppbmFuIFdlaQogICh3ZWl6bjExKS4KLSBS
ZWZ1c2VkIGEgZGFlbW9uIGxvZ2luIHdoZW4gdGhlIGdyb3VwIGxvb2t1cCBmb3IgYSByZWFsIGFj
Y291bnQgZmFpbHMgaW5zdGVhZAogIG9mIHNraXBwaW5nIHRoZSBgQGdyb3VwYCBydWxlIGFuZCBj
b250aW51aW5nIHRvIGEgbGF0ZXIgb25lLgoKIyMjIEJVRyBGSVhFUzoKLSBUcmVhdGVkIHVuc3Vw
cG9ydGVkIG5vLWZvbGxvdyBzeW1saW5rIGNobW9kIG9wZXJhdGlvbnMgYXMgc2tpcHBlZCByYXRo
ZXIgdGhhbgogIHRyYW5zZmVyIGZhaWx1cmVzLiBUaGlzIHJlc3RvcmVzIHN5bWxpbmsgY29waWVz
IGZyb20gc3lzdGVtcyB3aGljaCBwcmVzZXJ2ZQogIG5vbi1kZWZhdWx0IHN5bWxpbmsgbW9kZXMg
dG8gcmVjZWl2ZXJzIHdoaWNoIGNhbm5vdCBzZXQgdGhlbS4KLSBQcmVzZXJ2ZWQgZmFrZS1zdXBl
ciBhY2Nlc3MgYW5kIGRlZmF1bHQgQUNMIHJlY29yZHMgZHVyaW5nIHRoZSB4YXR0ciBkZWxldGlv
bgogIHBhc3MuIEFDTCByZWNvcmRzIHJlbWFpbiBvd25lZCBieSBgLS1hY2xzYCByYXRoZXIgdGhh
biBiZWluZyByZW1vdmVkIGJ5CiAgYC0teGF0dHJzYC4KLSBGaXhlZCBgLS1jb3B5LWFzYCB3aXRo
IGEgbnVtZXJpYyB1c2VyIElEIHNvIHN1cHBsZW1lbnRhcnkgZ3JvdXBzIGFyZQogIGluaXRpYWxp
c2VkIGZvciB0aGUgcmVzb2x2ZWQgYWNjb3VudCBuYW1lLgotIFByZXNlcnZlZCBrbm93bi1uYW1l
IG9wZXJhdGlvbnMgYmVuZWF0aCBzZWFyY2hhYmxlIGJ1dCB1bnJlYWRhYmxlIGRpcmVjdG9yaWVz
CiAgb24gbWFjT1MuIE5hdGl2ZSBjb25maWd1cmF0aW9uIG5vdyBwcm92ZXMgbG9va3VwLCBjcmVh
dGlvbiwKICBwZXJtaXNzaW9uLXJldm9jYXRpb24gYW5kIG5vLWZvbGxvdyBiZWhhdmlvdXIgYmVm
b3JlIHNlbGVjdGluZyBhIHRyYXZlcnNhbAogIGRlc2NyaXB0b3IuIFVudmVyaWZpZWQgdGFyZ2V0
cyBmYWlsIGNsb3NlZCBpbnN0ZWFkIG9mIHVzaW5nIHJhY2VhYmxlIHBhdGhzLgotIFJlamVjdGVk
IGNvbmZpZyBhbmQgZmlsdGVyIGZpbGVzIGFmdGVyIHJlYWQgb3Igc3RyZWFtIHNldHVwIGVycm9y
cyBpbnN0ZWFkCiAgb2YgYWNjZXB0aW5nIHBhcnRpYWwgY29udGVudHMuIE1PVEQgYW5kIGAtLWVh
cmx5LWlucHV0YCByZWFkcyBub3cgc3RvcCBvbgogIEkvTyBlcnJvcnMgaW5zdGVhZCBvZiBsb29w
aW5nOyBpbnRlcnJ1cHRlZCByZWFkcyByZXRhaW4gdGhlaXIgZGF0YS4KLSBGaXhlZCBhbiBvdXQt
b2YtYm91bmRzIHJlYWQgd2hpbGUgcmVwb3J0aW5nIGFuIGluY29tcGxldGUgZGFlbW9uIGNvbmZp
ZwogIHNlY3Rpb24gaGVhZGVyLgotIFByZXNlcnZlZCBzZW5kZXIgZmlsZS1vcGVuIGVycm9ycyB3
aGVuIGNsb3NpbmcgYSBoZWxkIGRpcmVjdG9yeSBkZXNjcmlwdG9yCiAgZHVyaW5nIGAtLWNvcHkt
bGlua3NgIHRyYW5zZmVycy4KLSBDaGFuZ2VkIHRvIGAvYCBpbW1lZGlhdGVseSBhZnRlciBhIG1v
ZHVsZSBjaHJvb3QsIGJlZm9yZSBzZWxlY3RpbmcgYW4gaW5uZXIKICBtb2R1bGUgZGlyZWN0b3J5
LiBBIGZhaWxlZCB3b3JraW5nLWRpcmVjdG9yeSByZXNldCBhYm9ydHMgdGhlIGNvbm5lY3Rpb24u
Ci0gUHJlc2VydmVkIGV4aXN0aW5nIGRlc3RpbmF0aW9uIGRhdGEgd2hlbiBgLS1hcHBlbmRgIG9y
IGAtLWFwcGVuZC12ZXJpZnlgIGlzCiAgY29tYmluZWQgd2l0aCBgLS1zcGFyc2VgLiBBIHJlc3Vt
ZWQgdHJhbnNmZXIgY291bGQgcmVwbGFjZSB0aGUgZXhpc3RpbmcKICBwcmVmaXggd2l0aCBhIGhv
bGUuCi0gUmVmdXNlZCBhbiBgLS1pbnBsYWNlYCB1cGRhdGUgd2hlbiBpdHMgYC0tYmFja3VwYCBj
b3B5IGNhbm5vdCBiZSBjb21wbGV0ZWx5CiAgd3JpdHRlbiwgZ2l2ZW4gaXRzIHhhdHRycyBvciBj
bG9zZWQuIFRoZSBvbmx5IGNvcHkgb2YgdGhlIG9sZCBkYXRhIGNvdWxkCiAgcHJldmlvdXNseSBi
ZSBvdmVyd3JpdHRlbiBhZnRlciB0aGUgYmFja3VwIGhhZCBmYWlsZWQuCi0gUmV0dXJuZWQgZXhp
dCBjb2RlIDIzIHdoZW4gYW4gdXBkYXRlIGlzIGRpc2NhcmRlZCBiZWNhdXNlIGl0cyBiYWNrdXAg
b3IgaXRzCiAgYC0tZGVsYXktdXBkYXRlc2Agc3RhZ2luZyBkaXJlY3RvcnkgY291bGQgbm90IGJl
IGNyZWF0ZWQuIFRoZSBvbGQgZmlsZSB3YXMKICBrZXB0IGJ1dCB0aGUgcnVuIGNvdWxkIHJlcG9y
dCBzdWNjZXNzLgotIFJlcG9ydGVkIGAtLWRlbGV0ZS1kZWxheWAgZmFpbHVyZXMgd2hpY2ggbGVh
dmUgcXVldWVkIGRlbGV0aW9ucyB1bmRvbmUuCiAgV2l0aG91dCBpbmNyZW1lbnRhbCByZWN1cnNp
b24gYSBmYWlsZWQgcXVldWUgZmFsbHMgYmFjayB0bwogIGAtLWRlbGV0ZS1hZnRlcmAuCi0gUmVw
b3J0ZWQgcmVhZCBlcnJvcnMgb24gYC0tZmlsZXMtZnJvbWAgaW5wdXQgaW5zdGVhZCBvZiB0cmVh
dGluZyB0aGUgbmFtZXMKICByZWFkIHNvIGZhciBhcyB0aGUgY29tcGxldGUgbGlzdC4KLSBSZXR1
cm5lZCBleGl0IGNvZGUgMjMgcmF0aGVyIHRoYW4gMjQgd2hlbiBhIHRyYW5zZmVyIGVycm9yIGFu
ZCBhIHZhbmlzaGVkCiAgc291cmNlIGZpbGUgb2NjdXIgaW4gdGhlIHNhbWUgcnVuLgotIFJldHVy
bmVkIGV4aXQgY29kZSAyMyBmcm9tIGAtLXJlYWQtYmF0Y2hgIHdoZW4gYSBmaWxlIGZhaWxzIHZl
cmlmaWNhdGlvbiBhbmQKICB0aGUgYmF0Y2ggaGFzIG5vIHJlc2VuZCBmb3IgaXQuIFRoZSBydW4g
Y291bGQgaGFuZyBvciwgd2l0aG91dCBpbmNyZW1lbnRhbAogIHJlY3Vyc2lvbiwgcmVwb3J0IHN1
Y2Nlc3MgKCMxMjQ4KS4KLSBLZXB0IHVud3JpdHRlbiBkYXRhIGluIG9yZGVyIGFmdGVyIGEgZmFp
bGVkIGJ1ZmZlcmVkIHdyaXRlIHNvIGEgbGF0ZXIgZmx1c2gKICBjYW5ub3QgcmVwZWF0IG9yIHNr
aXAgcGFydCBvZiBhIGZpbGUuCi0gRml4ZWQgaGFuZ3Mgd2l0aCBgLS1oYXJkLWxpbmtzYCBhZnRl
ciBhIHNvdXJjZSBmaWxlIGNhbm5vdCBiZSBvcGVuZWQsIGEKICB0cmFuc2ZlciBmYWlscyBvciBh
biBgLS1pbnBsYWNlYCBiYWNrdXAgZmFpbHMuCi0gRmluaXNoZWQgaGFyZC1saW5rZWQgZmlsZXMg
d2hpY2ggYXJlIHN0aWxsIGJlaW5nIHNlbnQgYmVmb3JlIGVuZGluZyBhIHRyYW5zZmVyCiAgd2l0
aG91dCBpbmNyZW1lbnRhbCByZWN1cnNpb24uIEEgZmlsZSB3aGljaCBjb3VsZCBub3QgYmUgb3Bl
bmVkIG9yIGhhZCB0byBiZQogIHNlbnQgYWdhaW4gY291bGQgZW5kIHRoZSBydW4gd2l0aCBhIHBy
b3RvY29sIGVycm9yLgotIFNlbnQgYSBoYXJkLWxpbmtlZCBmaWxlIGFnYWluIHdoZW4gaXRzIGRh
dGEgZmFpbGVkIHZlcmlmaWNhdGlvbiBhbmQgb3RoZXIKICBtZW1iZXJzIG9mIHRoZSBncm91cCB3
ZXJlIHdhaXRpbmcgZm9yIGl0LiBQcmV2aW91c2x5IGl0IGtlcHQgdGhlIHdyb25nIGRhdGEKICBh
bmQgdGhlIG90aGVyIG1lbWJlcnMgd2VyZSBtaXNzaW5nIHdoaWxlIHRoZSBydW4gcmVwb3J0ZWQg
c3VjY2VzcyBvciBodW5nLgotIENvbnRpbnVlZCB3aXRoIGxhdGVyIHNvdXJjZXMgYWZ0ZXIgYSBz
b3VyY2UgZGlyZWN0b3J5IGRpc2FwcGVhcnMgZHVyaW5nIGEKICB0cmFuc2Zlci4gRXZlcnl0aGlu
ZyBhZnRlciBpdCB3YXMgc2tpcHBlZCBiZWZvcmUuCi0gUHJlc2VydmVkIGRpcmVjdG9yaWVzIGFu
ZCB0aGVpciByZXF1ZXN0ZWQgYXR0cmlidXRlcyBpbiBgLS1iYWNrdXAtZGlyYCB3aGVuCiAgcmVt
b3ZpbmcgdGhlbSBkdXJpbmcgYSBkZWxldGlvbiBwYXNzLiBUaGUgb3JpZ2luYWwgZGlyZWN0b3J5
IGlzIGxlZnQgaW4gcGxhY2UKICBpZiBpdHMgYmFja3VwIGZhaWxzLgotIFRvbGVyYXRlZCBhIHJl
ZnVzZWQgcGVybWlzc2lvbiBjaGFuZ2Ugd2hlbiBuZWl0aGVyIGAtLXBlcm1zYCBub3IKICBgLS1l
eGVjdXRhYmlsaXR5YCB3YXMgcmVxdWVzdGVkLiBUaGlzIHJlc3RvcmVzIGNvcGllcyB0byBmaWxl
c3lzdGVtcyB3aGljaAogIHJlamVjdCBjaG1vZC4KLSBTa2lwcGVkIFNvbGFyaXMgZG9vcnMgYW5k
IGV2ZW50IHBvcnRzIGFuZCBCU0Qgd2hpdGVvdXRzIGluc3RlYWQgb2YgYWJvcnRpbmcKICB0aGUg
dHJhbnNmZXIgd2l0aCBhbiBpbnZhbGlkIGZpbGUgbW9kZSBlcnJvciAoIzExNDMpLgotIFJlc3Rv
cmVkIHRyYW5zZmVycyB0byBBbmRyb2lkIHNoYXJlZCBzdG9yYWdlLCB3aGVyZSBhIHBhcmVudCBk
aXJlY3RvcnkgY2FuCiAgYmUgb3BlbmVkIGJ1dCBub3QgaW5zcGVjdGVkLiBUaGVzZSBoYXZlIGZh
aWxlZCBzaW5jZSAzLjUKCltDaGFuZ2Vsb2cgdHJ1bmNhdGVkIGFzIGl0IGV4Y2VlZHMgNTAwMCBj
aGFyYWN0ZXJzOwp0aGUgZnVsbCBjaGFuZ2Vsb2cgY2FuIGJlIGZvdW5kIGluIGFuIGF0dGFjaG1l
bnQgdG8gdGhlIEFVSCBlbWFpbF0KLS0tCiAuLi4tcHJvdG90eXBlcy10by1mdW5jdGlvbi1kZWNs
YXJhdGlvbnMucGF0Y2ggfCAyMCArKysrKysrKystLS0tLS0tLS0tCiAuLi4vcnN5bmMvZmlsZXMv
ZGV0ZXJtaXNtLnBhdGNoICAgICAgICAgICAgICAgfCAgNCArKy0tCiAuLi4vcnN5bmMvZmlsZXMv
bWFrZWZpbGUtbm8tcmVidWlsZC5wYXRjaCAgICAgfCAgNiArKystLS0KIC4uLi9yc3luYy97cnN5
bmNfMy41LjIuYmIgPT4gcnN5bmNfMy41LjMuYmJ9ICB8ICAyICstCiA0IGZpbGVzIGNoYW5nZWQs
IDE2IGluc2VydGlvbnMoKyksIDE2IGRlbGV0aW9ucygtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1k
ZXZ0b29scy9yc3luYy97cnN5bmNfMy41LjIuYmIgPT4gcnN5bmNfMy41LjMuYmJ9ICg5NyUpCgpk
aWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JzeW5jL2ZpbGVzLzAwMDEtQWRkLW1p
c3NpbmctcHJvdG90eXBlcy10by1mdW5jdGlvbi1kZWNsYXJhdGlvbnMucGF0Y2ggYi9tZXRhL3Jl
Y2lwZXMtZGV2dG9vbHMvcnN5bmMvZmlsZXMvMDAwMS1BZGQtbWlzc2luZy1wcm90b3R5cGVzLXRv
LWZ1bmN0aW9uLWRlY2xhcmF0aW9ucy5wYXRjaAppbmRleCA5ZjI3MWZhNmUyLi5jNGRmZDVhMDMy
IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnN5bmMvZmlsZXMvMDAwMS1BZGQt
bWlzc2luZy1wcm90b3R5cGVzLXRvLWZ1bmN0aW9uLWRlY2xhcmF0aW9ucy5wYXRjaAorKysgYi9t
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnN5bmMvZmlsZXMvMDAwMS1BZGQtbWlzc2luZy1wcm90b3R5
cGVzLXRvLWZ1bmN0aW9uLWRlY2xhcmF0aW9ucy5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20g
NWRiNjE4NWU5NTkyOWI3ZWRjNjY1YjVmMDI5ZmZkNmE2ZjkwMGViMyBNb24gU2VwIDE3IDAwOjAw
OjAwIDIwMDEKK0Zyb20gNDAzZjM2MDhiMGI0MWM5MjBiZjU3NDA2NDMzMGU3YjM3NTdjNWM2MSBN
b24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IEtoZW0gUmFqIDxyYWoua2hlbUBnbWFpbC5j
b20+CiBEYXRlOiBNb24sIDI5IEF1ZyAyMDIyIDE5OjUzOjI4IC0wNzAwCiBTdWJqZWN0OiBbUEFU
Q0hdIEFkZCBtaXNzaW5nIHByb3RvdHlwZXMgdG8gZnVuY3Rpb24gZGVjbGFyYXRpb25zCkBAIC0y
NCwxMCArMjQsMTAgQEAgU2lnbmVkLW9mZi1ieTogQXJjaGFuYSBQb2xhbXBhbGxpIDxhcmNoYW5h
LnBvbGFtcGFsbGlAd2luZHJpdmVyLmNvbT4KICA0IGZpbGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9u
cygrKSwgNCBkZWxldGlvbnMoLSkKIAogZGlmZiAtLWdpdCBhL2NoZWNrc3VtLmMgYi9jaGVja3N1
bS5jCi1pbmRleCA0YzkxYzJiLi5iMzYzNWEwIDEwMDY0NAoraW5kZXggNGRiMDlhMC4uNDI0ODcx
YyAxMDA2NDQKIC0tLSBhL2NoZWNrc3VtLmMKICsrKyBiL2NoZWNrc3VtLmMKLUBAIC03OTYsNyAr
Nzk2LDcgQEAgc3RhdGljIHZvaWQgdmVyaWZ5X2RpZ2VzdChzdHJ1Y3QgbmFtZV9udW1faXRlbSAq
bm5pLCBCT09MIGNoZWNrX2F1dGhfbGlzdCkKK0BAIC04ODQsNyArODg0LDcgQEAgc3RhdGljIHZv
aWQgdmVyaWZ5X2RpZ2VzdChzdHJ1Y3QgbmFtZV9udW1faXRlbSAqbm5pLCBCT09MIGNoZWNrX2F1
dGhfbGlzdCkKICB9CiAgI2VuZGlmCiAgCkBAIC0zNyw3ICszNyw3IEBAIGluZGV4IDRjOTFjMmIu
LmIzNjM1YTAgMTAwNjQ0CiAgI2lmIGRlZmluZWQgU1VQUE9SVF9YWEgzIHx8IGRlZmluZWQgVVNF
X09QRU5TU0wKICAJc3RydWN0IG5hbWVfbnVtX2l0ZW0gKm5uaTsKIGRpZmYgLS1naXQgYS9leGNs
dWRlLmMgYi9leGNsdWRlLmMKLWluZGV4IDc0NzZmNmEuLmI5MzlhMGMgMTAwNjQ0CitpbmRleCBh
N2QwMjdkLi5lMGQwMGRlIDEwMDY0NAogLS0tIGEvZXhjbHVkZS5jCiArKysgYi9leGNsdWRlLmMK
IEBAIC00NjAsNyArNDYwLDcgQEAgdm9pZCBpbXBsaWVkX2luY2x1ZGVfcGFydGlhbF9zdHJpbmco
Y29uc3QgY2hhciAqc19zdGFydCwgY29uc3QgY2hhciAqc19lbmQpCkBAIC01MCwxMSArNTAsMTEg
QEAgaW5kZXggNzQ3NmY2YS4uYjkzOWEwYyAxMDA2NDQKICAJaWYgKHBhcnRpYWxfc3RyaW5nX2J1
ZikgewogIAkJaWYgKHBhcnRpYWxfc3RyaW5nX2xlbikKIGRpZmYgLS1naXQgYS9sb2cuYyBiL2xv
Zy5jCi1pbmRleCBiZjMwZGY5Li43ZGE4MzFiIDEwMDY0NAoraW5kZXggYTg3NTM1My4uZjZmOTYz
YiAxMDA2NDQKIC0tLSBhL2xvZy5jCiArKysgYi9sb2cuYwotQEAgLTE0Nyw3ICsxNDcsNyBAQCBz
dGF0aWMgdm9pZCBsb2dpdChpbnQgcHJpb3JpdHksIGNvbnN0IGNoYXIgKmJ1ZikKLSAJfQorQEAg
LTIwMyw3ICsyMDMsNyBAQCBzdGF0aWMgdm9pZCBsb2dpdChpbnQgcHJpb3JpdHksIGNvbnN0IGNo
YXIgKmJ1Ziwgc2l6ZV90IGxlbikKKyAJZmx1c2hfbG9nX3N0cmVhbShsb2dmaWxlX2ZwKTsKICB9
CiAgCiAtc3RhdGljIHZvaWQgc3lzbG9nX2luaXQoKQpAQCAtNjMsMTAgKzYzLDEwIEBAIGluZGV4
IGJmMzBkZjkuLjdkYTgzMWIgMTAwNjQ0CiAgCWludCBvcHRpb25zID0gTE9HX1BJRDsKICAKIGRp
ZmYgLS1naXQgYS9tYWluLmMgYi9tYWluLmMKLWluZGV4IDYzYzM1YTEuLjJkMGMxNjUgMTAwNjQ0
CitpbmRleCA0YzY5N2JiLi40ODIyYzEzIDEwMDY0NAogLS0tIGEvbWFpbi5jCiArKysgYi9tYWlu
LmMKLUBAIC0yNTAsNyArMjUwLDcgQEAgdm9pZCByZWFkX2RlbF9zdGF0cyhpbnQgZikKK0BAIC0y
NzIsNyArMjcyLDcgQEAgdm9pZCByZWFkX2RlbF9zdGF0cyhpbnQgZikKICAJc3RhdHMuZGVsZXRl
ZF9maWxlcyArPSBzdGF0cy5kZWxldGVkX3NwZWNpYWxzID0gcmVhZF92YXJpbnRfYm91bmRlZChm
LCAwLCBNQVhfV0lSRV9ERUxfU1RBVCwgImRlbGV0ZWRfc3BlY2lhbHMiKTsKICB9CiAgCkBAIC03
NCw0ICs3NCw0IEBAIGluZGV4IDYzYzM1YTEuLjJkMGMxNjUgMTAwNjQ0CiArc3RhdGljIHZvaWQg
YmVjb21lX2NvcHlfYXNfdXNlcih2b2lkKQogIHsKICAJY2hhciAqZ25hbWU7Ci0gCXVpZF90IHVp
ZDsKKyAJY29uc3Qgc3RydWN0IHBhc3N3ZCAqcHcgPSBOVUxMOwpkaWZmIC0tZ2l0IGEvbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL3JzeW5jL2ZpbGVzL2RldGVybWlzbS5wYXRjaCBiL21ldGEvcmVjaXBl
cy1kZXZ0b29scy9yc3luYy9maWxlcy9kZXRlcm1pc20ucGF0Y2gKaW5kZXggODg4M2Y5ZmZhYi4u
ZTc2ZGNlMDJjZCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JzeW5jL2ZpbGVz
L2RldGVybWlzbS5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnN5bmMvZmlsZXMv
ZGV0ZXJtaXNtLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSA2MzdkM2U2ZGQ2NDE0Yzg5YjNh
MGU5NmVjY2JiOGIzN2QxNzlhY2VjIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSA1OTE5
MmZkMzc0YmZlMDczOWE2MzU0YWFhM2NmYTk4NWM1NmU2M2RkIE1vbiBTZXAgMTcgMDA6MDA6MDAg
MjAwMQogRnJvbTogUmljaGFyZCBQdXJkaWUgPHJpY2hhcmQucHVyZGllQGxpbnV4Zm91bmRhdGlv
bi5vcmc+CiBEYXRlOiBTdW4sIDIxIEZlYiAyMDIxIDA5OjQ1OjQ4ICswMDAwCiBTdWJqZWN0OiBb
UEFUQ0hdIHJzeW5jOiBGaXggYSBmaWxlIHNvcnRpbmcgZGV0ZXJtaW5pc20gaXNzdWUKQEAgLTI1
LDcgKzI1LDcgQEAgaHR0cHM6Ly9naXRodWIuY29tL1dheW5lRC9yc3luYy9jb21taXQvZDMwODVm
N2FkZDM4YTVjZjgzM2EwYjMxY2IwNjM3ZmY0NmM4MGY4ZAogIDEgZmlsZSBjaGFuZ2VkLCA1IGlu
c2VydGlvbnMoKykKIAogZGlmZiAtLWdpdCBhL01ha2VmaWxlLmluIGIvTWFrZWZpbGUuaW4KLWlu
ZGV4IDlkZTY4N2UuLjQ0YThlZTYgMTAwNjQ0CitpbmRleCAzZjkwYjJiLi45ZGUwNjU2IDEwMDY0
NAogLS0tIGEvTWFrZWZpbGUuaW4KICsrKyBiL01ha2VmaWxlLmluCiBAQCAtMjgsNiArMjgsMTEg
QEAgTUtESVJfUD1ATUtESVJfUEAKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9y
c3luYy9maWxlcy9tYWtlZmlsZS1uby1yZWJ1aWxkLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3JzeW5jL2ZpbGVzL21ha2VmaWxlLW5vLXJlYnVpbGQucGF0Y2gKaW5kZXggNDczNGYyYzdj
NC4uZDY0NDdlYTNjNyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JzeW5jL2Zp
bGVzL21ha2VmaWxlLW5vLXJlYnVpbGQucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3JzeW5jL2ZpbGVzL21ha2VmaWxlLW5vLXJlYnVpbGQucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1G
cm9tIDc5YjMxOTRlZmZmN2U1NWFlOWQwZmFkYzQwZDQ1YmVjNGJkMzdlYTcgTW9uIFNlcCAxNyAw
MDowMDowMCAyMDAxCitGcm9tIDVjMDYzNzFjNWQ3MDEzYmNjNmU4YmJkNjhiYTcxMTFjZDlkM2Y1
MTcgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBSb3NzIEJ1cnRvbiA8cm9zcy5idXJ0
b25AaW50ZWwuY29tPgogRGF0ZTogVHVlLCAxMiBBcHIgMjAxNiAxNTo1MTo1NCArMDEwMAogU3Vi
amVjdDogW1BBVENIXSByc3luYzogcmVtb3ZlIHVwc3RyZWFtJ3MgcmVidWlsZCBsb2dpYwpAQCAt
MTMsMTAgKzEzLDEwIEBAIFNpZ25lZC1vZmYtYnk6IFJvc3MgQnVydG9uIDxyb3NzLmJ1cnRvbkBp
bnRlbC5jb20+CiAgMSBmaWxlIGNoYW5nZWQsIDU0IGRlbGV0aW9ucygtKQogCiBkaWZmIC0tZ2l0
IGEvTWFrZWZpbGUuaW4gYi9NYWtlZmlsZS5pbgotaW5kZXggM2E1ZDUwOS4uOWRlNjg3ZSAxMDA2
NDQKK2luZGV4IDNkNDg2MTQuLjNmOTBiMmIgMTAwNjQ0CiAtLS0gYS9NYWtlZmlsZS5pbgogKysr
IGIvTWFrZWZpbGUuaW4KLUBAIC0zMDYsNjAgKzMwNiw2IEBAIGNvbmY6IGNvbmZpZ3VyZS5zaCBj
b25maWcuaC5pbgorQEAgLTM0NSw2MCArMzQ1LDYgQEAgY29uZjogY29uZmlndXJlLnNoIGNvbmZp
Zy5oLmluCiAgLlBIT05ZOiBnZW4KICBnZW46IGNvbmYgcHJvdG8uaCBtYW4gZ2l0LXZlcnNpb24u
aAogIApkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JzeW5jL3JzeW5jXzMuNS4y
LmJiIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JzeW5jL3JzeW5jXzMuNS4zLmJiCnNpbWlsYXJp
dHkgaW5kZXggOTclCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9yc3luYy9yc3lu
Y18zLjUuMi5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JzeW5jL3JzeW5jXzMu
NS4zLmJiCmluZGV4IDI5OWI0NDQ4OTguLjJiN2M1ODRiOGIgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1kZXZ0b29scy9yc3luYy9yc3luY18zLjUuMi5iYgorKysgYi9tZXRhL3JlY2lwZXMtZGV2
dG9vbHMvcnN5bmMvcnN5bmNfMy41LjMuYmIKQEAgLTE2LDcgKzE2LDcgQEAgU1JDX1VSSSA9ICJo
dHRwczovL2Rvd25sb2FkLnNhbWJhLm9yZy9wdWIvJHtCUE59L3NyYy8ke0JQfS50YXIuZ3ogXAog
ICAgICAgICAgICBmaWxlOi8vZGV0ZXJtaXNtLnBhdGNoIFwKICAgICAgICAgICAgZmlsZTovLzAw
MDEtQWRkLW1pc3NpbmctcHJvdG90eXBlcy10by1mdW5jdGlvbi1kZWNsYXJhdGlvbnMucGF0Y2gg
XAogICAgICAgICAgICAiCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiYTEwZDU5MTgyNTI1MWUwNzBm
NzRjOThkZjNkYWFkMTk1ZGVmNGVkODFiNGEyZGUxNjE2OTAyNmFlYTMzZjZjOCIKK1NSQ19VUklb
c2hhMjU2c3VtXSA9ICI1ZTdiZjU4MTc0NmU4OWJjZWI4ZjA3ZWUwNzM3ZThlNTA3Y2U4NTAyYTkz
OTM1NGEyNGRhMTQxMWM0ZGM4NDQ2IgogCiAjIE91dC1vZi10cmVlIGJ1aWxkcyBkb24ndCBpbnN0
YWxsIHRoZSBkb2N1bWVudGF0aW9uIGN1cnJlbnRseQogIyBodHRwczovL2dpdGh1Yi5jb20vUnN5
bmNQcm9qZWN0L3JzeW5jL2lzc3Vlcy84NDYKLS0gCjIuNDcuMQoK

--===============2773776515142454566==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="rsync-changelog.txt"

# NEWS for rsync 3.5.3 (29 Dec 2026)
## Changes in this version:

### SECURITY FIXES:
- CVE-2026-155834 (MEDIUM): A daemon user could skip their own `deny` or `ro`
  rule in `auth users` by changing the case of their username. Rsync matches
  usernames exactly but the system's account lookup may ignore case. With
  `alice:deny, @staff`, logging in as `ALICE` with the password for `@staff`
  was accepted. A username which differs from the account's own spelling is now
  refused when an `@group` rule is reached. Reported by Christopher Meng
  (cicku).
- CVE-2026-155835 (MEDIUM): Daemon `@group` rules could check the groups of the
  wrong account when accounts share a UID. A user could gain access given to
  the other account or skip a `deny` or `ro` rule for their own group. Groups
  are now looked up by the username which logged in. Reported by Zinan Wei
  (weizn11).
- Refused a daemon login when the group lookup for a real account fails instead
  of skipping the `@group` rule and continuing to a later one.

### BUG FIXES:
- Treated unsupported no-follow symlink chmod operations as skipped rather than
  transfer failures. This restores symlink copies from systems which preserve
  non-default symlink modes to receivers which cannot set them.
- Preserved fake-super access and default ACL records during the xattr deletion
  pass. ACL records remain owned by `--acls` rather than being removed by
  `--xattrs`.
- Fixed `--copy-as` with a numeric user ID so supplementary groups are
  initialised for the resolved account name.
- Preserved known-name operations beneath searchable but unreadable directories
  on macOS. Native configuration now proves lookup, creation,
  permission-revocation and no-follow behaviour before selecting a traversal
  descriptor. Unverified targets fail closed instead of using raceable paths.
- Rejected config and filter files after read or stream setup errors instead
  of accepting partial contents. MOTD and `--early-input` reads now stop on
  I/O errors instead of looping; interrupted reads retain their data.
- Fixed an out-of-bounds read while reporting an incomplete daemon config
  section header.
- Preserved sender file-open errors when closing a held directory descriptor
  during `--copy-links` transfers.
- Changed to `/` immediately after a module chroot, before selecting an inner
  module directory. A failed working-directory reset aborts the connection.
- Preserved existing destination data when `--append` or `--append-verify` is
  combined with `--sparse`. A resumed transfer could replace the existing
  prefix with a hole.
- Refused an `--inplace` update when its `--backup` copy cannot be completely
  written, given its xattrs or closed. The only copy of the old data could
  previously be overwritten after the backup had failed.
- Returned exit code 23 when an update is discarded because its backup or its
  `--delay-updates` staging directory could not be created. The old file was
  kept but the run could report success.
- Reported `--delete-delay` failures which leave queued deletions undone.
  Without incremental recursion a failed queue falls back to
  `--delete-after`.
- Reported read errors on `--files-from` input instead of treating the names
  read so far as the complete list.
- Returned exit code 23 rather than 24 when a transfer error and a vanished
  source file occur in the same run.
- Returned exit code 23 from `--read-batch` when a file fails verification and
  the batch has no resend for it. The run could hang or, without incremental
  recursion, report success (#1248).
- Kept unwritten data in order after a failed buffered write so a later flush
  cannot repeat or skip part of a file.
- Fixed hangs with `--hard-links` after a source file cannot be opened, a
  transfer fails or an `--inplace` backup fails.
- Finished hard-linked files which are still being sent before ending a transfer
  without incremental recursion. A file which could not be opened or had to be
  sent again could end the run with a protocol error.
- Sent a hard-linked file again when its data failed verification and other
  members of the group were waiting for it. Previously it kept the wrong data
  and the other members were missing while the run reported success or hung.
- Continued with later sources after a source directory disappears during a
  transfer. Everything after it was skipped before.
- Preserved directories and their requested attributes in `--backup-dir` when
  removing them during a deletion pass. The original directory is left in place
  if its backup fails.
- Tolerated a refused permission change when neither `--perms` nor
  `--executability` was requested. This restores copies to filesystems which
  reject chmod.
- Skipped Solaris doors and event ports and BSD whiteouts instead of aborting
  the transfer with an invalid file mode error (#1143).
- Restored transfers to Android shared storage, where a parent directory can
  be opened but not inspected. These have failed since 3.5.0 (#1170).
- Kept human-readable numbers at three significant digits when rounding
  carries. 9,999 bytes is now `10.0K` rather than `10.00K` and 999,999 bytes
  is `1.00M` rather than `1000K` (#1249).
- Restored the speed of non-daemon `--link-dest` transfers, which had been
  much slower since 3.5.0 because each lookup walked the whole basis path
  again (#1180).
- Restored nested Unix sockets under `--specials` on platforms such as FreeBSD
  where rsync can bind through a checked destination directory (#1209).
- Copied every child directory when a source directory is read-only and
  modification times are not preserved (#609).
- Added the `munge symlinks` prefix when a daemon backup has to recreate a
  symlink instead of renaming it.
- Rejected user and group IDs which are too large instead of using a truncated
  value in `--chown`, `--usermap` and `--groupmap` (#1237).
- Rejected units, decimals and overflow in `--stop-after` and overflow in
  `--stop-at` instead of stopping at the wrong time (#1206, #1223).
- Sent keepalives while hashing files for `--checksum` so large files no longer
  reach the peer's `--timeout`. Client uploads using protocols below 30 cannot
  send them (#839).
- Preserved complete logfile records and escaped undecodable bytes (#1162).
- Reported buffered diagnostic and logfile write failures instead of returning
  success after dropping output.
- Fixed locale-dependent option and daemon keyword matching and parsed
  fractional sizes exactly.
- Fixed user xattr transfers on NetBSD and a silent loss of xattrs on Cygwin
  when the name list did not fit the initial buffer. Growing an existing xattr
  is refused on NetBSD because FFS can corrupt other attributes.
- Resumed writes interrupted by a child process exiting, retried when another
  process creates the same logfile and accepted filesystems which do not
  support default ACLs.
- Exited successfully from a daemon connection which only lists modules (#639).
- Avoided a division by zero in `--progress` when an empty file grows during a
  transfer.
- Kept the `--info=progress2` time field as an estimate until the transfer ends
  and showed `??:??:??` when data remains but nothing is moving. Without
  incremental recursion the estimate leaves out files which needed no transfer.

### ENHANCEMENTS:
- Added `--fuzzy-tree` to find a read-only delta basis elsewhere in the
  destination for a missing or renamed file. File placement and deletion timing
  are unchanged.
- Added `--ignore-non-existing-directory` to skip source directories which do
  not exist at the destination while still adding files to those which do
  (#595).
- Added `--skip-dir-with` to omit source directories marked by a regular file in
  recursive local copies without deletion.
- Added `--update-links` to skip newer destination symlinks independently of
  `--update`.
- Added `--compare-dest-per-dir` and `--copy-dest-per-dir` to reuse missing
  regular files' bases within an existing local destination tree.
- Added `--file-transfer-budget` to bound the logical size of regular files
  admitted for transfer in a local copy.
- Added `--placement-log` for local receivers to record verified regular files
  that reached their final names.
- Added `--chmod-dest` for fake-super backups. Physical file and directory
  permissions can be set independently of those stored for restoration.
- Added `--stream-source` for local FIFO transfers on supported Linux builds. An
  exact byte count and EOF are required before a regular destination is
  replaced.
- Added `--preserve-nodump` to preserve the native `nodump` flag on regular
  files and directories in local FreeBSD transfers.
- Accepted `--files-from` with one source and no destination to list the
  selected entries (#473).
- Added SHA-3 (`sha3-256`, `sha3-384` and `sha3-512`) and SHA-256 (`sha256`)
  transfer checksums for builds with OpenSSL support. Default negotiation is
  unchanged.
- Accepted `TCP_CONGESTION=NAME` in socket options on supported Linux builds and
  distinguished unknown names, unavailable options and malformed values.
- Allowed daemon modules to apply PAM account policy after rsync authentication.
  Both build-time support and the module setting are disabled by default.
- Accepted `unix:` in module host rules for named Unix domain sockets and PROXY
  protocol headers on those sockets when `unix:` or `*` is listed as a trusted
  proxy (#1164, #1205).
- Added `--with-rsyncd-distconf` to build a daemon which reads a vendor
  configuration when `/etc/rsyncd.conf` is absent (#551).
- Provided an optional systemd drop-in which restricts the daemon's process
  execution (#800).
- Let rrsync administrators require a server-side transfer log outside the
  restricted directory with `-log FILE`. Transfers are refused when the log
  cannot be opened and later write failures are reported.
- Used NEON for rolling checksums on AArch64 and SVE on AArch64 Linux where the
  CPU supports it (#1233, #1242).
- Reused checked directories for ordinary scans and file reads beneath a
  verified sender root and avoided redundant stats in fresh receiver
  directories.
- Added socat as an `rsync-ssl` TLS transport with certificate and hostname
  verification plus client-certificate support.
- Verified IP address certificates in `rsync-ssl` with OpenSSL and accepted
  IPv6 addresses (#1036).
- Added receiver-side `--time-only` for archives that preserve a source file's
  modification time while storing its data in another form (#719).
- Let rrsync senders skip missing operands with `--ignore-missing-args`.
  The transfer is refused if every operand is missing (#1174).
- Reduced the sender's memory use on large files by storing block checksums at
  their transmitted width (#1232).
- Used `getentropy()` for temporary file names where available instead of
  opening `/dev/urandom` for each file (#1163).
- Aligned names in daemon module listings where the padding fits the line
  limit.

### BUILD AND TESTS:
- Resolved the extra libraries needed to link a static OpenSSL and allowed
  builds from source trees without the bundled popt and zlib (#426, #608).
- Fixed AVX2 detection for the assembly checksum benchmark (#501).
- Reworked test discovery, platform profiles and JSON test results. The runner
  now lives under `testsuite/` and uses Python 3.7 or later with no third-party
  Python packages.
- Expanded native platform tests and historical-peer checks in both executable
  roles. Added Android Bionic and Termux application tests and cross-platform
  transfers over SSH and daemon connections.
- Added installed-binary TLS checks, release-archive qualification and Linux
  storage tests for encrypted volumes, mount boundaries, space exhaustion,
  device transfers and `--copy-as`.

| 29 Dec 2026  | 3.5.3  |                  | 33          |

--===============2773776515142454566==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/rsync/rsync-dbg: PKGSIZE changed from 1697792 to 1909568 (+12%)
packages/x86-64-v3-poky-linux/rsync/rsync-src: PKGSIZE changed from 1619571 to 1787208 (+10%)
packages/x86-64-v3-poky-linux/rsync/rsync: PKGSIZE changed from 631205 to 715407 (+13%)

--===============2773776515142454566==--
