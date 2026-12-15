Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1537.1797378005535497859
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=nxFBGrZt;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so12207055e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378004; x=1797982804; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fMwwjvOpxCsYRYVRgTHI++rrfO0WD2dMsrsv0Rt41Fk=;
        b=nxFBGrZth0lNPVpVgp3GyhnvG678SOEFIodfM+OFJ/tiF2vZLZsTW9Scn3ksDw7Zu8
         OHfyVNbqE8Pwx29eEvF5/sL8E1QruQR5wtBrI6VxVl3yNIEsnAK6PvooxzZ/P77el9G/
         Oq0dmL9jJbfz2kptlg8om40c8ZTzGbiIPJeJvhscjnRAINnz6XhvSo3Y0zwzEwqNFxTk
         1GixxMhyXeMBSnE0MEBYaw5M3RpdAIgw6JpcIZ0+IrA7EcX9bxsq64yBlJ3oju1DF+uj
         1SM5kPKRrnitJ197b72ka9o3voBUzmkQvbgHSDYRKrV7+T03K2A2vQQ8p7GBokCrDzHC
         NUAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378004; x=1797982804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fMwwjvOpxCsYRYVRgTHI++rrfO0WD2dMsrsv0Rt41Fk=;
        b=HDsvbpy3uCqlaXftHE+LLxFfdcEFbOiNN7BMuXjZv5yeoJSDLM+yt0ZBBDq3/RsVrJ
         qpn1q2T9Fl6aOYznVFr5L+Ca2QGSWia3qnwahgLPO8eSbVgFZWs3htGitML2ZrmJfOgW
         BnI41ZwbmilSyWiv/SvboVTH6WvkmmsH0TIsrYM+zXVFo/cSnBtXYhChO7ypSQ0pJd1h
         EjyZTvWNWKoyKNRsWSIIHwRyOCs/JruOhC7zhH4uk2es94kLr1U62eAeMGall9bl4Emd
         c3I6Ol8Ao3bS+gWphH5WffAZ/SqJDzFKEbk6SjtaUSRFbf8JbEJPUCLSQO/cDqw3jBtQ
         mujg==
X-Gm-Message-State: AB4q+uG2Xb8nbrZ18G/ke30pOI4BJ1YHL9L5QqwUW1EB/WOZf4GbrEJC
	LdzBjTF1NwVEd06F+cQ1+DnfdYdZmkeHI7xnOEEnhHMyBxcBGv4xJfYvoDiKDzxKGjZtqshhiK0
	N5PZ/R94=
X-Gm-Gg: AZFdTZffPdFDyhFNurAbajy0azxNBW47thoRTB5W3MET+SPrQkGEharVfjfhPZ2ow3h
	u4L4CyQh9tiOzgsR9xDbfvQ8H4LZRSjj5WK0zTSTOpGAKTbCKkxGnxS2ODp+aPuzlXKkmpOL01M
	sQU/OeKC0OO+3IwUi2muY+MihHTrU1h5JO22O5UUXHB3rO9RrAd8F9AWUGWMH4NPB+WHSLSru9+
	4Kq38Yuk96cMvEq7amCadMFAartkIh/ceFxysh5mkvw7kNEfNPD//c6BdAI0dp3MDQxrGoDyO3w
	WWJr6L451ndtB5RijsjN/MhyGIzVv255256HZdxbPSJ7YQvmPUU18/hS9vrrIiOsK67ANnbHhLf
	nMwgEj3GtqDfWxFgRK1DAExATRWwPN8RaREFfEI9B6fQqURr0O4LBBxP4tTwnRhcSXWTiAutoGS
	rNm1svert6qDVTy7YHaS5xFMxmbuwcMhoRL21xYTaFUPRIk36pYu42AuefmhdQwOytjd+o9VfFk
	fa/ZXopRkazMMqQeKK2DF9CeYTl9jNVUeHZ2hFAfd7G4PHcAwyapGEH3gj12mL0G/UYo+cpbSw1
	+6jUNsDmhi1V3kbUhZUR6zPTXDpl6+QV0pjPmClnO6Bl6AJ+6747HR0RS+vd4L1N/eX1/G/H4ma
	uZar6g64SW6F8M2Y35cvnjHVtXpa75raYIr2FT4lNc/WfukTb4WhLL5ByMSKajpVgwcA7W8Y=
X-Received: by 2002:a05:600c:6b15:b0:4bc:38fc:8140 with SMTP id 5b1f17b1804b1-4bd9327f7demr9311855e9.2.1797378004016;
        Tue, 15 Dec 2026 15:40:04 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.03
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:03 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 53/78] avahi: Fix CVE-2026-59987
Date: Wed, 16 Dec 2026 00:38:48 +0100
Message-ID: <8a3b7e9cd6c1b135c5af19290ff0e72688475708.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253010
Content-Type: text/plain; charset="utf-8"

From: Yogita Urade <yurade@cisco.com>

This patch applies the upstream fix as referenced in [3],
using the commits shown in [1] and [2].

I enabled tests and assertions in the validation build.
avahi-common/domain-test passed (exit 0) with --enable-tests
and assertions active.

[1] https://github.com/avahi/avahi/commit/41c005670c596e1f7c5fc00c5a47cffa8185ef25
[2] https://github.com/avahi/avahi/commit/5456796db28204c8dfc61b14814f52f4b3645530
[3] https://github.com/avahi/avahi/security/advisories/GHSA-4v6h-9g73-wm5j
[4] https://github.com/avahi/avahi/pull/939

Signed-off-by: Yogita Urade <yurade@cisco.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-connectivity/avahi/avahi_0.8.bb  |  2 +
 .../avahi/files/CVE-2026-59987_p1.patch       | 64 +++++++++++++++++++
 .../avahi/files/CVE-2026-59987_p2.patch       | 43 +++++++++++++
 3 files changed, 109 insertions(+)
 create mode 100644 meta/recipes-connectivity/avahi/files/CVE-2026-59987_p1.patch
 create mode 100644 meta/recipes-connectivity/avahi/files/CVE-2026-59987_p2.patch

diff --git a/meta/recipes-connectivity/avahi/avahi_0.8.bb b/meta/recipes-connectivity/avahi/avahi_0.8.bb
index 7c4ec2b935b..1ffb0292008 100644
--- a/meta/recipes-connectivity/avahi/avahi_0.8.bb
+++ b/meta/recipes-connectivity/avahi/avahi_0.8.bb
@@ -43,6 +43,8 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/avahi-${PV}.tar.gz \
            file://CVE-2025-68471.patch \
            file://CVE-2026-34933-1.patch \
            file://CVE-2026-34933-2.patch \
+           file://CVE-2026-59987_p1.patch \
+           file://CVE-2026-59987_p2.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/avahi/avahi/releases/"
diff --git a/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p1.patch b/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p1.patch
new file mode 100644
index 00000000000..9c1f3c95e7a
--- /dev/null
+++ b/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p1.patch
@@ -0,0 +1,64 @@
+From 41c005670c596e1f7c5fc00c5a47cffa8185ef25 Mon Sep 17 00:00:00 2001
+From: Evgeny Vereshchagin <evvers@ya.ru>
+Date: Mon, 22 Jun 2026 03:30:28 +0000
+Subject: [PATCH] common: make sure valid domain names can be normalized
+
+It fixes a bug where it was possible for unprivileged local users to
+crash avahi-daemon via D-Bus by calling the RecordBrowserNew method with
+bogus domain names. For example when the following commands were run
+```
+l=$(perl -e 'print(join(".", ("["x63)x15))')
+busctl call org.freedesktop.Avahi / org.freedesktop.Avahi.Server RecordBrowserNew "iisqqu" -- -1 -1 "$l" 0 0 0
+```
+avahi-daemon crashed with
+```
+avahi-daemon: dbus-protocol.c:984: dbus_prepare_record_browser_object: Assertion `key' failed.
+==2424==
+==2424== Process terminating with default action of signal 6 (SIGABRT)
+==2424==    at 0x4B31DCC: __pthread_kill_implementation (in /usr/lib64/libc.so.6)
+==2424==    by 0x4AD6F8D: raise (in /usr/lib64/libc.so.6)
+==2424==    by 0x4ABE7B2: abort (in /usr/lib64/libc.so.6)
+==2424==    by 0x4ABF803: __libc_message_impl.cold (in /usr/lib64/libc.so.6)
+==2424==    by 0x4ACEE44: __assert_fail (in /usr/lib64/libc.so.6)
+==2424==    by 0x4002FB8: dbus_prepare_record_browser_object.cold (dbus-protocol.c:984)
+==2424==    by 0x400E4E9: dbus_select_browser.isra.0 (dbus-protocol.c:1119)
+==2424==    by 0x400FCA0: msg_server_impl (dbus-protocol.c:1185)
+==2424==    by 0x4A75DA3: dbus_connection_dispatch (in /usr/lib64/libdbus-1.so.3.38.3)
+==2424==    by 0x4014122: dispatch_timeout_callback.lto_priv.0 (dbus-watch-glue.c:105)
+==2424==    by 0x489CB4F: avahi_simple_poll_dispatch (in /usr/lib64/libavahi-common.so.3.5.4)
+==2424==    by 0x4004EF7: run_server (main.c:1279)
+==2424==    by 0x4004EF7: main (main.c:1708)
+```
+
+https://github.com/avahi/avahi/security/advisories/GHSA-4v6h-9g73-wm5j
+
+CVE: CVE-2026-59987
+Upstream-Status: Backport [https://github.com/avahi/avahi/commit/41c005670c596e1f7c5fc00c5a47cffa8185ef25]
+
+Signed-off-by: Yogita Urade <yurade@cisco.com>
+---
+ avahi-common/domain.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/avahi-common/domain.c b/avahi-common/domain.c
+index 88c6f01..5923a29 100644
+--- a/avahi-common/domain.c
++++ b/avahi-common/domain.c
+@@ -369,11 +369,15 @@ int avahi_is_valid_service_subtype(const char *t) {
+ 
+ int avahi_is_valid_domain_name(const char *t) {
+     int is_first = 1;
++    char normalized[AVAHI_DOMAIN_NAME_MAX];
+     assert(t);
+ 
+     if (strlen(t) >= AVAHI_DOMAIN_NAME_MAX)
+         return 0;
+ 
++    if (!(avahi_normalize_name(t, normalized, sizeof(normalized))))
++        return 0;
++
+     do {
+         char label[AVAHI_LABEL_MAX];
+ 
+-- 
+2.43.0
diff --git a/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p2.patch b/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p2.patch
new file mode 100644
index 00000000000..527c37eab2a
--- /dev/null
+++ b/meta/recipes-connectivity/avahi/files/CVE-2026-59987_p2.patch
@@ -0,0 +1,43 @@
+From 5456796db28204c8dfc61b14814f52f4b3645530 Mon Sep 17 00:00:00 2001
+From: Evgeny Vereshchagin <evvers@ya.ru>
+Date: Mon, 22 Jun 2026 02:07:24 +0000
+Subject: [PATCH] ci: add tests to make sure valid domain names can be normalized
+
+The unit test makes sure the specific domain name is rejected, the fuzz
+target makes sure that the invariant holds in general and the
+integration test makes sure that it all actually works via D-Bus without
+crashing anywhere.
+
+CVE: CVE-2026-59987
+Upstream-Status: Backport [https://github.com/avahi/avahi/commit/5456796db28204c8dfc61b14814f52f4b3645530]
+
+Backport Changes:
+- Adapted the focused domain-name unit test to Avahi 0.8; the upstream fuzz
+  target and D-Bus smoke-test file are absent from this source version.
+
+Signed-off-by: Yogita Urade <yurade@cisco.com>
+---
+ avahi-common/domain-test.c | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/avahi-common/domain-test.c b/avahi-common/domain-test.c
+index 3acc1c1..ca70a40 100644
+--- a/avahi-common/domain-test.c
++++ b/avahi-common/domain-test.c
+@@ -120,6 +120,14 @@ int main(AVAHI_GCC_UNUSED int argc, AVAHI_GCC_UNUSED char *argv[]) {
+     assert(avahi_is_valid_domain_name("."));
+     assert(avahi_is_valid_domain_name(""));
+ 
++    assert(!avahi_is_valid_domain_name(
++        "[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[."
++        "[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[."
++        "[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[."
++        "[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[[."
++        "["
++    ));
++
+     assert(avahi_normalize_name(".", t, sizeof(t)));
+     assert(avahi_normalize_name("", t, sizeof(t)));
+ 
+-- 
+2.35.6
