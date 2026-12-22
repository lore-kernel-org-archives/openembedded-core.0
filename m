Received: from mail-vk1-f177.google.com (mail-vk1-f177.google.com [209.85.221.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.69814.1797921282158067615
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 22:34:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=IaLh+k37;
 spf=pass (domain: gmail.com, ip: 209.85.221.177, mailfrom: karanmenaria819@gmail.com)
Received: by mail-vk1-f177.google.com with SMTP id 71dfb90a1353d-5f1d056da43so264132e0c.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 22:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797921281; x=1798526081; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yNScknmHBNVbUTbKUiKRbSd14n97kAkddc+blSXKnQI=;
        b=IaLh+k3782VbnnCgjvypxZjiqfx/3tyNx1hIkXz7VOGNzsep5rvSU9p5u5jqsTu8O5
         piXOQrgvoANCRbkMzT6G74n5hbT6h2kK4csqHwwY8iu+oE3yYqkXwtpv+mNQK3cR30yx
         yYhWPxkWvGYbPp4jbRrtqZbV0WmwHAo/Mi5fpEovcDQ4Z0xFzTt36FhJI4e/UXouKDEN
         m5BNr4spLFVpSQebAd+5UKJv4p5ItNtjkTICCrS9YRQynRPXc6weGsIWJ9W6Gi3oZ/F0
         KrDrQamkaNQzxRxqk8PTsvmm8D5FdjQdQKDLFeShZWtOkRDG2/oqbh4lVUnH8vO6kKj4
         EA2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921281; x=1798526081;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yNScknmHBNVbUTbKUiKRbSd14n97kAkddc+blSXKnQI=;
        b=a6KccyX9+aRri0ujAbtNNnVkC+CAg0TPqI9Rf/WV6Sx3uMHAtZnjBX95NrA/uk2bc0
         Q9lRbCy56k1/ihMk3K9EkimZJAcHECp59yW0LeAsuP4CaQEuI9FAJ8PzOQM6t2mUhvUh
         fabK7Vw4hxc7Iijx1TwPPz4QHiI31/Z+GEpDFHVcWCcf/dbf9t4iU8Gugcf64Exr4fRa
         zkrk3W4jKMLl/IINtyq608yOX2A2TQjio0Ocw8ARk/SyvyZTs8UPDkI5jp4oP+WUjkjt
         DSYoDIR9PRNsu/nGCBHXIGy7Znp8ExlAbjk9Dnqsxv+JQADraUdndrHRmifXznBxppZv
         1T5Q==
X-Gm-Message-State: AB4q+uHlkidgFy9NzApsGrq+x5Ugr3AqIiONy4GNTFV9kWmJglT7omPi
	5TSmTWvqL2B5d29Uy54dPlc5p7ca5QVMH43zfM91SLstuTtLWku86NOXbMvvsTa+
X-Gm-Gg: AZFdTZfpoZQiv9GAn9cFqLKBzRCNHJx+6nnpMtKIqhv1OgT5/sLEqRhWDn5QkWd9Lz5
	vidZx5w4pa/L4B0HpTZvm5TeQ36wZJvAOIc8ucWneJtfncW9L4PFaEo1WDqAInA1wYmvjQZ5X2k
	dOW5vMuN9KAe/nddcjmYrBGyUl2XfJ4EDI0R7caOXgrvAdWVwZPvhavHq4kROO4bKNAUVm+ik9D
	uu4H/9J/TIETrG4wLSgDaLU1MIAQOTCAhPjFVWpdfc4w8AviK1JP76ykbID/kWgc/w2RAlzs+v6
	7xwPu/8CpUUUQm0jNJ7OvbGWheqb640JeVrhha/IEl7VrVXt8aMNdoHgdw5IFrgZ8pJnvJ1HZlO
	mZgQ2kEpQsrwfO8GIR/2ThrGpUY6DQNgJjjInedSXew2xlUqyQ/mdZzbny7+ahYRN0YBkK/cNVy
	Dp83stS5bOT9Cq8Dwa2exf20SOaVhjdkxCDy6bjTLzZSJ93cO4HS42BbA9a7aZ+gQ/4dv7guV3F
	2dEp/qeeiIxxSvbRxio8CQuU3C33xzldgFRWneUIUYb7OeQ208J0wAgEGTKpDsmOddxH9CqfFtq
	ECM16U8W++g80eMRKZ4oXiXoef3f2OKjfXtm++iUY24PB7SqoO0YkhV6BA2kWkAdOL2/4sk7fXL
	Z+3aXJ3NXdlo=
X-Received: by 2002:a17:903:41c3:b0:2f7:6f9b:752b with SMTP id d9443c01a7336-2f77239e32bmr9589935ad.61.1797920780856;
        Mon, 21 Dec 2026 22:26:20 -0800 (PST)
Return-Path: <karanmenaria819@gmail.com>
Received: from secure-Virtual-Machine.mshome.net ([117.219.27.107])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0115sm61082155ad.9.2026.12.21.22.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:26:20 -0800 (PST)
From: Karan Menaria <karanmenaria819@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: alex.stewart@ni.com,
	Karan Menaria <karanmenaria819@gmail.com>
Subject: [PATCH] opkg: backport fixes for a crash and a leak in the file owner update
Date: Tue, 22 Dec 2026 11:56:13 +0530
Message-ID: <20261222062613.114667-1-karanmenaria819@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 07:19:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253549
Content-Type: text/plain; charset="utf-8"

opkg 0.10.0 has two bugs that are fixed on opkg master but not yet in a
release:

- "opkg list-upgradable" can crash with a segmentation fault in
  configurations that use the internal solver. The cause is a
  use-after-free in file_hash_set_file_owner(), reported as
  https://bugzilla.yoctoproject.org/show_bug.cgi?id=15200 since 2023.
- file_list_remove_elt() leaks the path and link_target strings of every
  removed file record.

Add the libopkg source hunks of the two upstream commits as patches:

  71349b7a46f0 libopkg: fix use-after-free in file owner update
  fbb0223169c6 libopkg: fix leak in file_list_remove_elt

The upstream commits also add regression tests. They are not carried
here, because the recipe only needs the source change.

The patches can be dropped when the recipe is upgraded to a release
that contains them.

Fixes [YOCTO #15200]

Signed-off-by: Karan Menaria <karanmenaria819@gmail.com>
---
 ...-use-after-free-in-file-owner-update.patch | 42 +++++++++++++++++++
 ...pkg-fix-leak-in-file_list_remove_elt.patch | 41 ++++++++++++++++++
 meta/recipes-devtools/opkg/opkg_0.10.0.bb     |  2 +
 3 files changed, 85 insertions(+)
 create mode 100644 meta/recipes-devtools/opkg/opkg/0004-libopkg-fix-use-after-free-in-file-owner-update.patch
 create mode 100644 meta/recipes-devtools/opkg/opkg/0005-libopkg-fix-leak-in-file_list_remove_elt.patch

diff --git a/meta/recipes-devtools/opkg/opkg/0004-libopkg-fix-use-after-free-in-file-owner-update.patch b/meta/recipes-devtools/opkg/opkg/0004-libopkg-fix-use-after-free-in-file-owner-update.patch
new file mode 100644
index 0000000000..a0f10294b7
--- /dev/null
+++ b/meta/recipes-devtools/opkg/opkg/0004-libopkg-fix-use-after-free-in-file-owner-update.patch
@@ -0,0 +1,42 @@
+From: Karan Menaria <karanmenaria819@gmail.com>
+Subject: [PATCH] libopkg: fix use-after-free in file owner update
+
+pkg_info_preinstall_check() runs twice in one "opkg list-upgradable":
+once from opkg_list_upgradable_cmd() and again from
+prepare_upgrade_list(). On the second run every file is already owned
+by the package being processed, so old_owning_pkg equals owning_pkg in
+file_hash_set_file_owner().
+
+The condition guarding the removal did not test for this, so
+file_list_remove_elt() freed an entry of the list that
+pkg_info_preinstall_check() was iterating over. The caller then read
+installed_file->path from freed memory and crashed intermittently, with
+internal solver configurations.
+
+Only transfer file ownership when the previous owner is a different
+package.
+
+Fixes bug 15200: https://bugzilla.yoctoproject.org/show_bug.cgi?id=15200
+
+Only the libopkg source hunk of the upstream commit is carried here.
+The upstream commit also changes CHANGELOG.md and adds a regression
+test, which are not needed to build the recipe.
+
+Upstream-Status: Backport [https://git.yoctoproject.org/opkg/commit/?id=71349b7a46f0ee591446d466367a1d6726f99b28]
+Signed-off-by: Karan Menaria <karanmenaria819@gmail.com>
+---
+diff --git a/libopkg/pkg_hash.c b/libopkg/pkg_hash.c
+index e9d33d5..7ca82a7 100644
+--- a/libopkg/pkg_hash.c
++++ b/libopkg/pkg_hash.c
+@@ -978,7 +978,9 @@ void file_hash_set_file_owner(const char *file_name, pkg_t * owning_pkg)
+      * symlink to a directory. Therefore, do not remove the file_name
+      * from old_owning_pkg's list file in such cases.
+      */
+-    if (old_owning_pkg && !file_is_dir(long_file_name) && !file_is_symlink_to_dir(long_file_name)) {
++    if (old_owning_pkg && old_owning_pkg != owning_pkg
++            && !file_is_dir(long_file_name)
++            && !file_is_symlink_to_dir(long_file_name)) {
+         if (!old_owning_pkg->installed_files)
+             pkg_get_installed_files(old_owning_pkg);
+         file_list_remove_elt(old_owning_pkg->installed_files, file_name);
diff --git a/meta/recipes-devtools/opkg/opkg/0005-libopkg-fix-leak-in-file_list_remove_elt.patch b/meta/recipes-devtools/opkg/opkg/0005-libopkg-fix-leak-in-file_list_remove_elt.patch
new file mode 100644
index 0000000000..9b8159513f
--- /dev/null
+++ b/meta/recipes-devtools/opkg/opkg/0005-libopkg-fix-leak-in-file_list_remove_elt.patch
@@ -0,0 +1,41 @@
+From: Karan Menaria <karanmenaria819@gmail.com>
+Subject: [PATCH] libopkg: fix leak in file_list_remove_elt
+
+file_list_remove_elt() freed the element returned by
+void_list_remove_elt() as if it were a plain string. The element is a
+file_info_t, so the structure was freed but its path and link_target
+strings were leaked.
+
+Release the strings with file_info_deinit() before freeing the
+structure.
+
+Only the libopkg source hunk of the upstream commit is carried here.
+The upstream commit also changes CHANGELOG.md and adds a regression
+test, which are not needed to build the recipe.
+
+Upstream-Status: Backport [https://git.yoctoproject.org/opkg/commit/?id=fbb0223169c6614544730ebc7ed63937e67d26e6]
+Signed-off-by: Karan Menaria <karanmenaria819@gmail.com>
+---
+diff --git a/libopkg/file_list.c b/libopkg/file_list.c
+index 03c3c12..b3ebc05 100644
+--- a/libopkg/file_list.c
++++ b/libopkg/file_list.c
+@@ -90,11 +90,13 @@ static int file_list_cmp(const void *left, const void *right)
+ 
+ void file_list_remove_elt(file_list_t *list, const char *path)
+ {
+-    char *str = void_list_remove_elt((void_list_t *)list,
+-                                     (void *)path,
+-                                     file_list_cmp);
+-    if (str)
+-        free(str);
++    file_info_t *info = void_list_remove_elt((void_list_t *)list,
++                                             (void *)path,
++                                             file_list_cmp);
++    if (info) {
++        file_info_deinit(info);
++        free(info);
++    }
+ }
+ 
+ file_list_elt_t *file_list_first(file_list_t *list)
diff --git a/meta/recipes-devtools/opkg/opkg_0.10.0.bb b/meta/recipes-devtools/opkg/opkg_0.10.0.bb
index de6c1dfad6..79a326ff53 100644
--- a/meta/recipes-devtools/opkg/opkg_0.10.0.bb
+++ b/meta/recipes-devtools/opkg/opkg_0.10.0.bb
@@ -17,6 +17,8 @@ SRC_URI = "https://downloads.yoctoproject.org/releases/${BPN}/${BPN}-${PV}.tar.g
            file://0001-opkg_conf-create-opkg.lock-in-run-instead-of-var-run.patch \
            file://0002-config.h.in-add-missing-WITH_SHA256-define.patch \
            file://0003-CMakeLists-take-the-default-architecture-from-the-ta.patch \
+           file://0004-libopkg-fix-use-after-free-in-file-owner-update.patch \
+           file://0005-libopkg-fix-leak-in-file_list_remove_elt.patch \
            file://run-ptest \
            "
 
-- 
2.43.0

