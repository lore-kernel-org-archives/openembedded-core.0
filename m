Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62567.1797898953452914940
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=U4pUo7lO;
 spf=pass (domain: smile.fr, ip: 209.85.128.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so2695355e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898952; x=1798503752; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AWUd78CiOnFrMJxBYYqK0hLKDdizH0SCClfZOdO2tKw=;
        b=U4pUo7lOwq5QYalaOAaFl4Du57nk5GHYjkUSYTsUIkO0U3MCww/wfUL2Am7P9HzsGz
         hxrcncaCXOzBzBoKw1cLeNm2mnYxSxxQabF09odeNwzKt99P5sRf0sIvujkUFF7fU044
         PVwK5AAq35vXZevSKDG/p2pLWy1/S3UuT+BtYbWTwJc3gJxnEPNKFfd8BAY53SuJW0al
         6LKePIgteMlOoCRuz9w4ZzGqp0Ef1ql/5v+HkfAF+9n9qFpOaq9qb6f9FRWnNDEVBSKW
         XqDxYRQrWTrncMs43vgkxNhrI0fm69ciLssEDN3xwqBKqSxYuEgTrB0OPTFgHEZEh9N4
         z6oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898952; x=1798503752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AWUd78CiOnFrMJxBYYqK0hLKDdizH0SCClfZOdO2tKw=;
        b=sfUkbHQDFFLHNoTcfUpBBOnHxDQzvbrRfeXBjKT2IJ6lIlsnZGRf571Y1ZG72S9Uhy
         XBUUSIr/TjD8kADhShdfW/T8FidBUXEqwLrExKNnuYiE6pGiRLxV9yWcYJL479zHBsoq
         tMM/e17i/MrDtcRlds8moqYQ+WkWqgE7JLdWmMw5zt1jaqCIi0xQ5gFP6tlqPM5OD1Z+
         zwgv9ajCFVtdUWV9/7PqtQXDmcHIfZ+AGcLXJNT2FcmNFgJJ2SM26NFnySK0V1WTP5So
         5RvY3FOBZ0ay1NM2vz6xMdQesn21h14Ng+wWqP+fp66hM+w9q2hD9mkokxwHBjRkJoMG
         1qVQ==
X-Gm-Message-State: AB4q+uFQn+NGK5uBVbhyLwEkg5WVpWFnWuHFzfn1Xot5ZSDCHpy7PI8h
	3/Hpowmw25vRfmmTJ9AILA7B/3PYA9JqKRAqnhyFxLb2pbv7ss2uV/m/hyHXUmWc4FP5qWJRq+P
	woAWK+1s=
X-Gm-Gg: AZFdTZfMwSKzaGR4eJUh4bLuSwEXda1ELZeHj5iqFsCJksSz1PLG145WjIASqOzjN4O
	qbno9Dznpm2dEwqRqp6Y4BwqhDLVOgDF+0mylgha31fEnG8na2wACdGiZXegL4YJPGtQ0pKvS4L
	KUYMHjfcZnjzHZjvAeTx3awFvoolB2K609E/EzbTJXKMpb9Bpvvh8tncA7jLBw2UoictVSJAJO+
	3UxKGaRw/cWUxlyXj+ff5gjkcSMbtaWQaDo5yJkC5rUmvqPH0uKIGpdcMQN/7ZE7Ul6mxqmJ8K3
	QIFOOcM84VAcr4CaqMqWajaHwBzYQ940YrtHIf6/uZ0sVM0NBeHOdFsujfyngeJDtk3tV8ufDBy
	IMufO46ViufDYXItK+VdO4zsTIwu/LGVH8z3bWd/sDG1hWYwngwUCLEyBMOKztnjnsqX9dJFp/1
	tQVFQtyUoBeD/Pejnynkv5uHN0hKZXavFQs0YOIEWoEocQZGkH/hcuTlnIFLEkRmjLxp4JsCO7g
	Bnzkzv+GLn8zYLvlriUU1e1N67SxQk20kFZw6cuMw/Vp1oUi5jADSmU1i8HK14BDzkUr4BwczC2
	JYZsUFznSaXeNxT7nb86Y6StFhTgjNhmyo8oa23+XDu96xaBimi9J+Zttl9MuW8ej3b5U1IrroZ
	JwyebOjj81ZG/puTSkeUdWVhq+3ldCEiUC1htN5NUBEkGdLjC8w==
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr5352855e9.17.1797898951901;
        Mon, 21 Dec 2026 16:22:31 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.31
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:31 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 11/34] bluez5: backport obexd phonebook-dummy and NewMissedCalls fixes
Date: Tue, 22 Dec 2026 01:21:43 +0100
Message-ID: <d5642b1d32957fc3cc6132d775a5975d1422be29.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253516
Content-Type: text/plain; charset="utf-8"

From: Jinwang Li <jinwang.li@oss.qualcomm.com>

Backport three obexd fixes from upstream:
- Fix FILE* leak in phonebook-dummy
- Fix the size of the PBAP NewMissedCalls parameter (uint8, not uint16)
- Report NewMissedCalls for the mch folder in the dummy backend

Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: upstream commit 75d7c3a71f6e8b446006345a956e8344e138b8b2]
---
 meta/recipes-connectivity/bluez5/bluez5.inc   |   3 +
 ...exd-Fix-FILE-leak-in-phonebook-dummy.patch |  47 ++++++++
 ...ap-Fix-NewMissedCalls-parameter-size.patch | 110 ++++++++++++++++++
 ...d-pbap-Report-NewMissedCalls-for-mch.patch |  74 ++++++++++++
 4 files changed, 234 insertions(+)
 create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch
 create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch
 create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch

diff --git a/meta/recipes-connectivity/bluez5/bluez5.inc b/meta/recipes-connectivity/bluez5/bluez5.inc
index a4dfb3fb696..684b7bbfd09 100644
--- a/meta/recipes-connectivity/bluez5/bluez5.inc
+++ b/meta/recipes-connectivity/bluez5/bluez5.inc
@@ -70,6 +70,9 @@ SRC_URI = "${KERNELORG_MIRROR}/linux/bluetooth/bluez-${PV}.tar.xz \
            file://0001-gobex-Fix-ABORT-response-being-discarded.patch \
            file://0001-obexd-pbap-Fix-u128_to_string-skipping-data-4.patch \
            file://0001-avdtp-Fix-use-after-free-in-connection_lost.patch \
+           file://0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch \
+           file://0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch \
+           file://0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch \
            "
 S = "${UNPACKDIR}/bluez-${PV}"
 
diff --git a/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch b/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch
new file mode 100644
index 00000000000..82c79416de0
--- /dev/null
+++ b/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phonebook-dummy.patch
@@ -0,0 +1,47 @@
+From 5d2e13be192451f1cff18670c6c08ffd74097077 Mon Sep 17 00:00:00 2001
+From: Jinwang Li <jinwang.li@oss.qualcomm.com>
+Date: Wed, 30 Sep 2026 15:39:53 +0800
+Subject: [PATCH] obexd: Fix FILE* leak in phonebook-dummy
+
+fdopen(fd, "r") transfers ownership of fd to the FILE stream, but the
+loop was calling close(fd) directly instead of fclose(fp), leaking the
+FILE structure and its stdio buffer on every vCard read. Also handle
+fdopen() failure, which was previously unchecked.
+
+Upstream-Status: Backport [https://github.com/bluez/bluez/commit/549f3d50686bbf18f01b949a913ddd10cb6e8b5c]
+Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
+---
+ obexd/plugins/phonebook-dummy.c | 10 +++++++++-
+ 1 file changed, 9 insertions(+), 1 deletion(-)
+
+diff --git a/obexd/plugins/phonebook-dummy.c b/obexd/plugins/phonebook-dummy.c
+index 0dce13f66..188429a21 100644
+--- a/obexd/plugins/phonebook-dummy.c
++++ b/obexd/plugins/phonebook-dummy.c
+@@ -164,6 +164,14 @@ static int foreach_vcard(DIR *dp, vcard_func_t func, uint16_t offset,
+ 		}
+ 
+ 		fp = fdopen(fd, "r");
++		if (fp == NULL) {
++			err = errno;
++			error("fdopen(%s): %s(%d)", filename, strerror(err),
++									err);
++			close(fd);
++			continue;
++		}
++
+ 		v = Parse_MIME_FromFile(fp);
+ 		if (v != NULL) {
+ 			func(filename, v, user_data);
+@@ -171,7 +179,7 @@ static int foreach_vcard(DIR *dp, vcard_func_t func, uint16_t offset,
+ 			n++;
+ 		}
+ 
+-		close(fd);
++		fclose(fp);
+ 	}
+ 
+ 	g_slist_free_full(sorted, g_free);
+-- 
+2.34.1
+
diff --git a/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch b/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch
new file mode 100644
index 00000000000..7d89c6f72c6
--- /dev/null
+++ b/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCalls-parameter-size.patch
@@ -0,0 +1,110 @@
+From ccc007643284de6b67d1ac0f34fe3556a1f374d8 Mon Sep 17 00:00:00 2001
+From: Jinwang Li <jinwang.li@oss.qualcomm.com>
+Date: Tue, 27 Oct 2026 15:10:45 +0800
+Subject: [PATCH] obexd/pbap: Fix NewMissedCalls parameter size
+
+NewMissedCalls is a one-byte apparam, but was encoded with
+g_obex_apparam_set_uint16(). Use uint8 instead, and update the
+phonebook callback type to match.
+
+Fixes: 398d3e23533a ("obexd: Make use of GObexApparam API")
+Upstream-Status: Backport [https://github.com/bluez/bluez/commit/f1af76b9868ef8f7f403d572f07fc533b1908eda]
+Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
+---
+ obexd/plugins/irmc.c              | 4 ++--
+ obexd/plugins/pbap.c              | 8 ++++----
+ obexd/plugins/phonebook-tracker.c | 2 +-
+ obexd/plugins/phonebook.h         | 2 +-
+ 4 files changed, 8 insertions(+), 8 deletions(-)
+
+diff --git a/obexd/plugins/irmc.c b/obexd/plugins/irmc.c
+index cfd8a45d4..b9888bbed 100644
+--- a/obexd/plugins/irmc.c
++++ b/obexd/plugins/irmc.c
+@@ -74,7 +74,7 @@ static const char *owner_vcard =
+ 		"END:VCARD\r\n";
+ 
+ static void phonebook_size_result(const char *buffer, size_t bufsize,
+-					int vcards, int missed,
++					int vcards, uint8_t missed,
+ 					gboolean lastpart, void *user_data)
+ {
+ 	struct irmc_session *irmc = user_data;
+@@ -90,7 +90,7 @@ static void phonebook_size_result(const char *buffer, size_t bufsize,
+ }
+ 
+ static void query_result(const char *buffer, size_t bufsize, int vcards,
+-				int missed, gboolean lastpart, void *user_data)
++			uint8_t missed, gboolean lastpart, void *user_data)
+ {
+ 	struct irmc_session *irmc = user_data;
+ 	const char *s, *t;
+diff --git a/obexd/plugins/pbap.c b/obexd/plugins/pbap.c
+index 9f8684863..3ee54f1fe 100644
+--- a/obexd/plugins/pbap.c
++++ b/obexd/plugins/pbap.c
+@@ -159,7 +159,7 @@ static void cache_clear(struct cache *cache)
+ }
+ 
+ static void phonebook_size_result(const char *buffer, size_t bufsize,
+-					int vcards, int missed,
++					int vcards, uint8_t missed,
+ 					gboolean lastpart, void *user_data)
+ {
+ 	struct pbap_session *pbap = user_data;
+@@ -186,7 +186,7 @@ static void phonebook_size_result(const char *buffer, size_t bufsize,
+ 		DBG("missed %d", missed);
+ 	}
+ 
+-	pbap->obj->apparam = g_obex_apparam_set_uint16(pbap->obj->apparam,
++	pbap->obj->apparam = g_obex_apparam_set_uint8(pbap->obj->apparam,
+ 							NEWMISSEDCALLS_TAG,
+ 							missed);
+ 
+@@ -194,7 +194,7 @@ static void phonebook_size_result(const char *buffer, size_t bufsize,
+ }
+ 
+ static void query_result(const char *buffer, size_t bufsize, int vcards,
+-				int missed, gboolean lastpart, void *user_data)
++			uint8_t missed, gboolean lastpart, void *user_data)
+ {
+ 	struct pbap_session *pbap = user_data;
+ 
+@@ -224,7 +224,7 @@ static void query_result(const char *buffer, size_t bufsize, int vcards,
+ 		pbap->obj->firstpacket = TRUE;
+ 	}
+ 
+-	pbap->obj->apparam = g_obex_apparam_set_uint16(pbap->obj->apparam,
++	pbap->obj->apparam = g_obex_apparam_set_uint8(pbap->obj->apparam,
+ 							NEWMISSEDCALLS_TAG,
+ 							missed);
+ 
+diff --git a/obexd/plugins/phonebook-tracker.c b/obexd/plugins/phonebook-tracker.c
+index eb7a84f46..2f7411312 100644
+--- a/obexd/plugins/phonebook-tracker.c
++++ b/obexd/plugins/phonebook-tracker.c
+@@ -488,7 +488,7 @@ struct phonebook_data {
+ 	GSList *contacts;
+ 	phonebook_cache_ready_cb ready_cb;
+ 	phonebook_entry_cb entry_cb;
+-	int newmissedcalls;
++	uint8_t newmissedcalls;
+ 	GCancellable *query_canc;
+ 	char *req_name;
+ 	int vcard_part_count;
+diff --git a/obexd/plugins/phonebook.h b/obexd/plugins/phonebook.h
+index c73ae73b8..f3150e1f6 100644
+--- a/obexd/plugins/phonebook.h
++++ b/obexd/plugins/phonebook.h
+@@ -61,7 +61,7 @@ struct apparam_field {
+  * Contacts will be returned in the vcard format.
+  */
+ typedef void (*phonebook_cb) (const char *buffer, size_t bufsize,
+-		int vcards, int missed, gboolean lastpart, void *user_data);
++		int vcards, uint8_t missed, gboolean lastpart, void *user_data);
+ 
+ /*
+  * Interface between the PBAP core and backends to
+-- 
+2.34.1
+
diff --git a/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch b/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch
new file mode 100644
index 00000000000..0acee298144
--- /dev/null
+++ b/meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedCalls-for-mch.patch
@@ -0,0 +1,74 @@
+From 2c5e3db7a44eb4eab697021ad465950cb7f24deb Mon Sep 17 00:00:00 2001
+From: Jinwang Li <jinwang.li@oss.qualcomm.com>
+Date: Tue, 27 Oct 2026 15:10:46 +0800
+Subject: [PATCH] obexd/pbap: Report NewMissedCalls for mch
+
+The dummy backend always reports zero NewMissedCalls. Count the
+vCards in the folder instead, capped at UINT8_MAX.
+
+Fixes PTS test PBAP/PSE/PBD/BV-05-C
+
+Upstream-Status: Backport [https://github.com/bluez/bluez/commit/d987dbc0f0817fa7927be174920713dfe2aaff13]
+Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
+---
+ obexd/plugins/phonebook-dummy.c | 23 ++++++++++++++++++++++-
+ 1 file changed, 22 insertions(+), 1 deletion(-)
+
+diff --git a/obexd/plugins/phonebook-dummy.c b/obexd/plugins/phonebook-dummy.c
+index 188429a21..d04cc98e0 100644
+--- a/obexd/plugins/phonebook-dummy.c
++++ b/obexd/plugins/phonebook-dummy.c
+@@ -41,6 +41,7 @@ struct dummy_data {
+ 	char *folder;
+ 	int fd;
+ 	guint id;
++	uint8_t newmissedcalls;
+ };
+ 
+ struct cache_query {
+@@ -244,7 +245,8 @@ static gboolean read_dir(void *user_data)
+ 	closedir(dp);
+ done:
+ 	/* FIXME: Missing vCards fields filtering */
+-	dummy->cb(buffer->str, buffer->len, count, 0, TRUE, dummy->user_data);
++	dummy->cb(buffer->str, buffer->len, count, dummy->newmissedcalls,
++							TRUE, dummy->user_data);
+ 
+ 	g_string_free(buffer, TRUE);
+ 
+@@ -360,6 +362,22 @@ static gboolean is_dir(const char *dir)
+ 	return S_ISDIR(st.st_mode);
+ }
+ 
++static uint8_t count_vcards(const char *folder)
++{
++	DIR *dp;
++	uint16_t count = 0;
++
++	dp = opendir(folder);
++	if (dp == NULL)
++		return 0;
++
++	foreach_vcard(dp, NULL, 0, UINT8_MAX, NULL, &count);
++
++	closedir(dp);
++
++	return count;
++}
++
+ char *phonebook_set_folder(const char *current_folder,
+ 		const char *new_folder, uint8_t flags, int *err)
+ {
+@@ -490,6 +508,9 @@ void *phonebook_pull(const char *name, const struct apparam_field *params,
+ 	dummy->folder = folder;
+ 	dummy->fd = -1;
+ 
++	if (g_strcmp0(name, PB_CALLS_MISSED) == 0)
++		dummy->newmissedcalls = count_vcards(folder);
++
+ 	if (err)
+ 		*err = 0;
+ 
+-- 
+2.34.1
+
