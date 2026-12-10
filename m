Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21600.1796912155735940736
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:15:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=m3EaZQ3l;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0DB6862995;
	Thu, 10 Dec 2026 14:15:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912154;
	b=ehdas5DdA0ludGN/pNrjg3CoQiHeRpCJZlI1gotU8+5pGlZUMt9CcVQgKJvSm3zNm95G
	 2LW5LYJ5kDA6Siv8bxK9jIZjznvH3Ts+HxgjZJm8aJbO60/il82KkExQu/eoN6owLykkR
	 Bp1uhd96XLx18h9lLOgn+sTdtj/7Yo/TDqwbBB3Tf8S/Km5wlTWUJL/MUCD8NPLb2lXri
	 gyAsJ4ZZFsDPW7OXd9/pdNgjz5VR1O64EdI8uNAZrssfepTS2PcRAEFldP0UDQl9WvvrU
	 KYQXbetCyIsvWN4a772EyzgetYOAiAIFahZ5SAhRwb6JzS32IHEgCCY5mTmebg8qtCA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912154;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=seUQIkFBzuE6NDTNcTDlzAG1oQ5DQfks2oSPflOPQKU=;
	b=cBBe5cv+mjLLjTccM4hZT+pRM6Nsbwg3wxLE8vZGtds8+Z7Jfa9GC16C9V0hbPRSS25e
	 kfrRCTBjh0L3YeoGQ/pLh3cZcDa7lJdNfk6oynRVm0g/kRIqj6AXKFwqZyNzdm9+eji+t
	 9YTJA2Q5+piktSN4xrs2XudoY+932S2TmHnIAnzS+2lj642JtU/5naXI47TD4DC99a7Eq
	 MkeSar9zpW8oefjLVtoXt+EhJxgHm2/J0vywI1+hC+dS9J1mxx74xrlcC9smM/n2bhtXA
	 a1knx+nP+IoYJAVwTDeY/V1WvcjEDLSEuA4nrdpsvI3V66Qh1uc1JIZUyF4mCleIACw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A14B11F00A04;
	Thu, 10 Dec 2026 14:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912154;
	bh=seUQIkFBzuE6NDTNcTDlzAG1oQ5DQfks2oSPflOPQKU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m3EaZQ3lZJdAwxqM4yZ8Hgxt/HUvlzt/+6vKWlFJ1s7RM1cvWQyuGAS9e64CrINxR
	 1fOwqT2/5b+OF+l2aomyNwOxzs2l8Cs0/Q5S6kBxFvtmSp5ggDLxbYHOCKxG+qA786
	 1B8ezc5az749AwjIFf/Sp5ijz2FdmNli40CenzCKwckFI1HPDrHDI4bGwSP7l07Qrz
	 XEUS/4+jodLVd5F3zeDUGSSxEOt3o+QKhvekYy0u2zubDvPUjrSWnAMCG+tkPFAH3e
	 GBKsDCaa/UedbIIoLQh7kIhM6IJVQqpne7NE/+HK5WilyUGoF2HDyUj5fPyfU8KaRe
	 IoMbgqUNiI8jQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3252E520C1;
	Thu, 10 Dec 2026 14:15:52 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:15:41 +0000
Subject: [wrynose][PATCH 5/7] busybox: fix CVE-2026-108119
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-5-131ccc42f758@ericsson.com>
References: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-131ccc42f758@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912150; l=7352;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=3S/TchRkz+W1DLACtwhwyDLsRwl2NTzT0FyKxBUASOk=;
 b=2TqQcHq72ehD1zwZYwz1Rn83t3vzzV7VdmG6yN2CweHOhI9bD8VHaG/qDE+WMrEztZyOH/YUx
 MvSHXuJmHukC5zM2uEXZyY4YNzQfFHgLmB8L21KyoRr+EgUnrn9F6w3
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:15:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252535

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-108119.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-108119

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/382008b3f07d78e3abbc50d00bb857622dbbfac6

Tested with ptest:
Before: PASSED: 662, FAILED: 0, SKIPPED: 89, ABORTED: 0
After: PASSED: 663, FAILED: 0, SKIPPED: 89, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-108119.patch          | 171 +++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.37.0.bb        |   1 +
 2 files changed, 172 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-108119.patch b/meta/recipes-core/busybox/busybox/CVE-2026-108119.patch
new file mode 100644
index 0000000000..383a7b8369
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-108119.patch
@@ -0,0 +1,171 @@
+From b5af88ff9c9ccd784f0056efcff1fe1d9848ad3f Mon Sep 17 00:00:00 2001
+From: Denys Vlasenko <vda.linux@googlemail.com>
+Date: Fri, 9 Oct 2026 16:37:30 +0200
+Subject: [PATCH] tar: protect against Symlink+Hardlink attack
+
+function                                             old     new   delta
+create_links_from_list                                93     190     +97
+
+Signed-off-by: Denys Vlasenko <vda.linux@googlemail.com>
+
+CVE: CVE-2026-108119
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/382008b3f07d78e3abbc50d00bb857622dbbfac6]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+---
+ archival/libarchive/unsafe_symlink_target.c | 54 ++++++++++++++++++---
+ testsuite/tar.tests                         | 39 +++++++++++++--
+ 2 files changed, 81 insertions(+), 12 deletions(-)
+
+diff --git a/archival/libarchive/unsafe_symlink_target.c b/archival/libarchive/unsafe_symlink_target.c
+index d764c89ab..65c782bdd 100644
+--- a/archival/libarchive/unsafe_symlink_target.c
++++ b/archival/libarchive/unsafe_symlink_target.c
+@@ -17,26 +17,64 @@ void FAST_FUNC create_or_remember_link(llist_t **link_placeholders,
+ 		return;
+ 	}
+ 	if (symlink(target, linkname) != 0) {
+-		/* shared message */
++		// shared message
+ 		bb_perror_msg_and_die("can't create %slink '%s' to '%s'",
+ 			"sym", linkname, target
+ 		);
+ 	}
+ }
+ 
++static int all_dir_components_are_dirs(char *path)
++{
++	struct stat sb;
++	char *slash;
++
++	slash = path;
++	while ((slash = strchr(slash, '/')) != NULL) {
++		int ok;
++		*slash = '\0';
++		ok = (lstat(path, &sb) == 0 && S_ISDIR(sb.st_mode));
++		*slash++ = '/';
++		if (!ok)
++			return 0;
++	}
++	return 1;
++}
++
+ void FAST_FUNC create_links_from_list(llist_t *list)
+ {
++	// This idea sounds better (fewer file ops):
++        //  Create hardlinks first, then symlinks.
++	// ^^^ but it breaks the "hardlink to symlink" case:
++	//  mkdir dir
++	//  >dir/a
++	//  ln -s ../dir/a dir/b
++	//  ln dir/b dir/c
++	//  mkdir new; tar cf - dir/a dir/b dir/c | tar -C new -xvf -
++	// On extract, 'c' will have no 'b' to be a hardlink to.
++
+ 	while (list) {
+ 		char *target;
++		char *linkname = list->data + 1;
+ 
+-		target = list->data + 1 + strlen(list->data + 1) + 1;
+-		if ((*list->data ? link : symlink) (target, list->data + 1)) {
+-			/* shared message */
+-			bb_error_msg_and_die("can't create %slink '%s' to '%s'",
+-				*list->data ? "hard" : "sym",
+-				list->data + 1, target
++		target = linkname + strlen(linkname) + 1;
++
++		// Check whether the linkname has suspicious components:
++		// SYMLINK_OUTSIDE_EXTRACT_DIR/etc/passwd sort of thing.
++		// (Our delayed creation of symlinks is not defending against it,
++		// we could create SYMLINK_OUTSIDE_EXTRACT_DIR ourself!)
++		if (!all_dir_components_are_dirs(linkname)) {
++			errno = ENOTDIR;
++			goto err;
++		}
++		if ((list->data[0] ? link : symlink) (target, linkname)) {
++			// shared message
++ err:
++			bb_perror_msg_and_die("can't create %slink '%s' to '%s'",
++				list->data[0] ? "hard" : "sym",
++				linkname, target
+ 			);
+-			/* Note: GNU tar 1.34 errors out only _after_ all links are (attempted to be) created */
++			// Note: GNU tar 1.34 errors out only _after_ all links are (attempted to be) created
+ 		}
+ 		list = list->link;
+ 	}
+diff --git a/testsuite/tar.tests b/testsuite/tar.tests
+index 78e768174..085b3ce7e 100755
+--- a/testsuite/tar.tests
++++ b/testsuite/tar.tests
+@@ -280,7 +280,7 @@ optional UUDECODE FEATURE_TAR_AUTODETECT FEATURE_SEAMLESS_BZ2
+ testing "tar does not extract into symlinks" "\
+ >>/tmp/passwd && uudecode -o input && tar xf input 2>&1 && rm passwd; cat /tmp/passwd; echo \$?
+ " "\
+-tar: can't create symlink 'passwd' to '/tmp/passwd'
++tar: can't create symlink 'passwd' to '/tmp/passwd': File exists
+ 0
+ " \
+ "" "\
+@@ -300,7 +300,7 @@ optional UUDECODE FEATURE_TAR_AUTODETECT FEATURE_SEAMLESS_BZ2
+ testing "tar -k does not extract into symlinks" "\
+ >>/tmp/passwd && uudecode -o input && tar xf input -k 2>&1 && rm passwd; cat /tmp/passwd; echo \$?
+ " "\
+-tar: can't create symlink 'passwd' to '/tmp/passwd'
++tar: can't create symlink 'passwd' to '/tmp/passwd': File exists
+ 0
+ " \
+ "" "\
+@@ -350,7 +350,7 @@ ls symlink/bb_test_evilfile
+ anything.txt
+ symlink
+ symlink/bb_test_evilfile
+-tar: can't create symlink 'symlink' to '/tmp'
++tar: can't create symlink 'symlink' to '/tmp': File exists
+ 1
+ ls: /tmp/bb_test_evilfile: No such file or directory
+ ls: bb_test_evilfile: No such file or directory
+@@ -376,7 +376,7 @@ mkdir dir
+ ln -s ../dir/a dir/b
+ ln dir/b dir/c
+ mkdir new
+-tar cf - dir/* | tar -C new -xvf - 2>&1
++tar cf - dir/a dir/b dir/c | tar -C new -xvf - 2>&1
+ ' "\
+ dir/a
+ dir/b
+@@ -386,4 +386,35 @@ dir/c
+ SKIP=
+ cd .. || exit 1; rm -rf tar.tempdir 2>/dev/null
+ 
++mkdir tar.tempdir && cd tar.tempdir || exit 1
++testing "tar Symlink+Hardlink attack: create symlink-to-outside and then create a hardlink in it" '\
++exec 2>&1
++mkdir 2tar || exit 1
++(
++cd 2tar || exit 1
++ln -s ..    gate
++ln -s gate  alias
++ln -s alias portal
++          > seed
++ln     seed portal/ESCAPED
++#^^^ the ESCAPED file is actually in ..!
++tar cf 2tar.tar \
++        alias \
++        gate \
++        portal \
++        seed \
++        portal/ESCAPED
++rm portal/ESCAPED alias gate portal seed
++tar xf 2tar.tar
++echo $?
++)
++test -e ESCAPED && echo "ESCAPED!"
++' "\
++tar: can't create directory 'portal': No such file or directory
++tar: can't create hardlink 'portal/ESCAPED' to 'seed': Not a directory
++1
++" \
++"" ""
++cd .. || exit 1; rm -rf tar.tempdir 2>/dev/null
++
+ exit $FAILCOUNT
diff --git a/meta/recipes-core/busybox/busybox_1.37.0.bb b/meta/recipes-core/busybox/busybox_1.37.0.bb
index 6fe8439146..3f89d5b10b 100644
--- a/meta/recipes-core/busybox/busybox_1.37.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.37.0.bb
@@ -71,6 +71,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-88832.patch \
            file://CVE-2026-88839.patch \
            file://CVE-2026-88831.patch \
+           file://CVE-2026-108119.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


