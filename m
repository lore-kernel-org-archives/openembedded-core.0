Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.69798.1797921205756975056
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 22:33:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=GIKJHzwL;
 spf=pass (domain: gmail.com, ip: 209.85.222.179, mailfrom: karanmenaria819@gmail.com)
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94caa6bc4d1so45114985a.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 22:33:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797921205; x=1798526005; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yNScknmHBNVbUTbKUiKRbSd14n97kAkddc+blSXKnQI=;
        b=GIKJHzwLjQAob02MFO3luBQDKNKz7I9Q9CSGlQ6WHuwi00IS7MKqCJZQ270hJb6tnQ
         EN/+Wv0PgP9Lt/uXD8D7Q68nyaQSyTasg6f8Fb3fv5O8sxfUIkSrkUF9PJtbae69zJk8
         aOFqi41S6g1rcKFLdCsQg4huBIlPYTvwYtN+lFxjxGGu7jWlWmM3298Qvz7rsI1ba7FQ
         OxXR7aVaLbmHqnPkM+DwxE6h0LSftaKWz9CrgxBZWDTR4gLvd1CjTNtXJjn0kbX9mdX6
         EghG+OKmklvjVxeMQ23oJB9V+evnoASTdtkXnBewtHOJhKa6rK8ki/orl8fXXlwG3lp0
         U0sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921205; x=1798526005;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yNScknmHBNVbUTbKUiKRbSd14n97kAkddc+blSXKnQI=;
        b=xCbIaUUnxDtLcrOqacEve43rZL6X4IBZvibml1+EHkF8UJxYrMetTv04pTfXvfOHn2
         AsUrJA+wLpY6evZ5PR7gdYesIGeI9FqdivLrZgTOoBPXxmdzg9xM3hQxzLZbyqKgenWf
         GO0n9HsSy04RH0bP4bOdA7nECJZDAq4+UpJAEdI5cvIUwGgUg8dbwR4aKYuGGFeiyfu4
         CAL+boTqqDt33w4APB+ADnKYT+OPEyso5QWBu3Pj+SCVSoQ4uorQjZ52b7sJyVjlOanG
         6Kop20I8kB5CwFiymiPCqhHQLSKbiNfaDB11QccBAGfeuZZd/HbKBU7PAoFMqQ4/q0/d
         43cg==
X-Gm-Message-State: AB4q+uGffKJ1tmL3jSng+7hU0t6hNFQVjTliiHliXjbTQvHpZEMpvpMW
	g/Tc43fggWTLzxzQmS8/MZHxMeE00+z/PJOLiYscg438csWuYEABoz0NJOB0ZTqL
X-Gm-Gg: AZFdTZdyBFJkJa1MiyoAq6yhiHBFxXMXyrew+GRNS1iNEnVuYWgCus0VTdalcTtnV0m
	amtN/JuztSyF3tkvn0h8hc0JtOETYro3fRj5coPUgpg/OkY32yykUAjT2xqJ+sib2DxExCV/AVq
	hO8lvqphYCcDP9CuMD8izFc4PEZDv9YfXJoQN+suFdadUOZw1XOfKo3+YSjbiMS97oJhM+TE7qL
	nCwUPsg6QZyEosO1Kca3TBwFFC12MyJkga0YCVDkEAkT/QZ4Srwv+gGX08YjDjlZZ+9sjELdU/+
	mdX88VSvxWawxy3vtaWHknENfJM5lb6EmD//zyAMEQX8FQ+sUOq4TRsIGd/HptePnrrtxIlueUj
	1pdgAsuCbFBVTQQNOwj+QItB1o3XsWw8zSe7iHup0+jEzkgwiNbsYSEAF5/Cga/ZqbOTx4R46Cs
	A2hH3t7gM4WYp7ka85aKnPG1GewXT41byw5WP1oHrC+Q2N6c/SveXdxE/rOoGk7n0OCiZhTMkov
	jkvVoR6M7Mn3xrCO8h0RJrJi84ReiNqsc7nGLGEU0Qln20x+tJBXs88HgJ4iB/TfbVfw3GAV8dN
	ZTGdZHLXlA2YugmAgTU2TONL0YIioapKDhQ1Yn3qKTkUVlqi86YLQ3u6mG7WdMTH8iLP+ecDXQ0
	XFBuGskYyG/c=
X-Received: by 2002:a17:90b:5286:b0:3bb:7487:6387 with SMTP id 98e67ed59e1d1-3bbbaebb5cfmr1023465a91.4.1797920706293;
        Mon, 21 Dec 2026 22:25:06 -0800 (PST)
Return-Path: <karanmenaria819@gmail.com>
Received: from secure-Virtual-Machine.mshome.net ([117.219.27.107])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm10864612a91.5.2026.12.21.22.25.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:25:05 -0800 (PST)
From: Karan Menaria <karanmenaria819@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: alex.stewart@ni.com,
	Karan Menaria <karanmenaria819@gmail.com>
Subject: [PATCH] opkg: backport fixes for a crash and a leak in the file owner update
Date: Tue, 22 Dec 2026 11:54:51 +0530
Message-ID: <20261222062451.114598-1-karanmenaria819@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 07:19:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253548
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

