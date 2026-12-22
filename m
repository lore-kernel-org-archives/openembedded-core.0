Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.72953.1797936922049709623
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 02:55:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=AmNgiKuN;
 spf=pass (domain: gmail.com, ip: 209.85.215.176, mailfrom: karanmenaria819@gmail.com)
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so304614a12.0
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 02:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797936921; x=1798541721; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yNScknmHBNVbUTbKUiKRbSd14n97kAkddc+blSXKnQI=;
        b=AmNgiKuNFPJ0Km1CTo0mO8Sg/7GA+3sR0ZlevNt/xujHVxiym3IZ0Jru4Ie9+Y8AL7
         PwPm0jcQriIzEyvY6phu4iKMeJ+41qQ7/La15FHSN+AYUAD+0rZVeNhVuPsRRNnbVfAY
         vxRgNkVG1iwd8gaFa3OnTa8f9qnCK6sKmwkIQAZj1AlD6DMx+cfHXyT/a83iFKVTA2CQ
         lLcx4Z4JODbVDvxvY2+Jfg7M/3nXy2KsEqRQNOLg1raCwSeVjCeAbLf0gPjZgA0MVAC0
         aZMdVOh++ld8AYKMs1MfCoaRUOkIDc0+AcaXTe6OeXgrhMJPINuXNTv41FlLD6syMYBT
         rZOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936921; x=1798541721;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yNScknmHBNVbUTbKUiKRbSd14n97kAkddc+blSXKnQI=;
        b=n0j+IntwLk7PgttfA4oVtbyqg64NuDnB6j038diQX+b6fJ+XvwtxPBPehsgwWr8GHO
         N0LQ4w8WqwqgNFGackIjjIfvpmR8BhqGMWbpFKVw9CgYYB3mgrlQRsTH/aZr2iypawje
         VZwPRAxZw+g2F0a0bRHJnnGiEFY2ZqjKij1Ujv976Y1wrpvQsJGMfWQOR4k24pe5GBIW
         CgFE2/fbvDHXgkjVfG2q/d/Wi49KDqk5Fk+rSOHDTwNFQ6jDLCaC0u3mV+JlcAQh1KRq
         aOukRtIC8cwQpyV+7GxbX1x8X/CmIsQPcQheTZpLUO5ZZpsWY+v9hkdKWlKti4YTohXL
         oqlA==
X-Gm-Message-State: AB4q+uEo4TRRsPqx42/knkR4QwdRqArt2qRLJNrt1tE5BLBOs9k0QduT
	QXgOYAXYyfyUJjMpp5cbSo4m2ZxxELOMkk38w/OwwHh+LrZMf/h1f3vdagGc4oIl
X-Gm-Gg: AZFdTZfOqEpoNplJhkhDoxHunbHDhV0YfIGZ9Zp/fiGySOG0I6ZRqsd8eu3bAA4Mxdp
	1KSJdYKR2wckgJu9PwccS/kLtTX0IUinZMtjpLrwZ3gZSbRqY2kkicxypXxWmYucG7JGnEd2bLA
	rghnAxy/DLBxUQb8FG6TNZ0suvdMbPonhxutLRD5x3hCAqegmRE5V3LxysXHhlPP5OGr5iK9tNI
	CdeWCPY7+faPcK1I9dicV2yQp8GKL4UmQwWf3oknmFZEOOV+MSyqc7E+4/anE89qd2k6XMFmoJg
	w5zBAgvUOmgVC9mKo8tKHw27Kx4UrxW0MT5dFChsIMZ6zFFfU52irBRTtGNdMVGD9mOEu/B6Nc5
	f5NTgTRqKCHtDITmmyIyKWlnVKMBBsjKMi6Of141vlLOT2gS8C3J1aIXkCUnngFKxhgh7r8DgSw
	vFmVva+vok/APa8RlbKOucWFBLQl5rTUJpXiMkW0Hecox0eyOlaulgrRAHeGEscNq/3DOPSwbyC
	wwRDgxQHJuSkGpPQOdfw8TVcgI6RGEFNF4fGIYzAkCIWOLjnZcEohmUtZ6hfvZJd25Pjbzf7jeV
	ymNmJUkIb+UbJ+FzD5dF5cVv6Z37t/qSgBXDfJcvdcTVcLIcQReQYgcbWIK8exyCQN5/jmslc6S
	Tm+sO4FcD
X-Received: by 2002:a05:6a21:8123:b0:430:1e7e:abd4 with SMTP id adf61e73a8af0-430dd12bc95mr1109710637.21.1797936921096;
        Tue, 22 Dec 2026 02:55:21 -0800 (PST)
Return-Path: <karanmenaria819@gmail.com>
Received: from secure-Virtual-Machine.mshome.net ([14.194.68.42])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm8537062a12.23.2026.12.22.02.55.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:55:20 -0800 (PST)
From: Karan Menaria <karanmenaria819@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: alex.stewart@ni.com,
	Karan Menaria <karanmenaria819@gmail.com>
Subject: [PATCH] opkg: backport fixes for a crash and a leak in the file owner update
Date: Tue, 22 Dec 2026 15:55:44 +0530
Message-ID: <20261222102544.118692-1-karanmenaria819@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 10:55:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253561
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

