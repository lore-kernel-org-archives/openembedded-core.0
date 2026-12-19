Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10949.1797661075819895020
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 22:17:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=pj+se4oD;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=oYJ467Km;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a28cf32656-f3c06d34-0304-4f22-89f9-badfaf9d8a35-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797661075;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=2gW58ly0NbrSk6gBdtRITtsGL7PKPhuVLqJcyX31hAQ=;
	b=pj+se4oD+LUOT7MklJPXq6qvmidxJWsRWg4wH0k8kAfA1MWuxNFmht5/daxBPN22
	03PZsPLvd+RIESzAusw0MxYGaNTJKtxez67NYPDDHVpQfZLDoDvxN8J2PUytuZwUP9B
	V8n84/9KHgJg8Rxg67OIOUseD60szE1bE+mCfHcA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797661075;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=2gW58ly0NbrSk6gBdtRITtsGL7PKPhuVLqJcyX31hAQ=;
	b=oYJ467KmJ6qmovURA+H9ohU0m3wNlHMyX3knmK3dfueZRq4waokWcIDw3g1ya/9O
	BXSAfF9BuqaT+wvYys+TGqPCqy3tc7OBu+uurUlXE9xhgOvO1uicYxBwHlAe0qRyoWU
	27BuIML+slgd5KGPd2WceYqlN6uhktDbw1uhlPgY=
Content-Type: multipart/mixed; boundary="===============8043622518746094070=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] cronie: upgrading to 1.8.0 SUCCEEDED
Message-ID: <010101a28cf32656-f3c06d34-0304-4f22-89f9-badfaf9d8a35-000000@us-west-2.amazonses.com>
Date: Sat, 19 Dec 2026 06:17:55 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.19-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 06:18:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253359

--===============8043622518746094070==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *cronie* to *1.8.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-cronie-upgrade-1.7.2-1.8.0.patch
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
From 0ca6a9c11ec16a0cf7ecd2d3faa44ada46ca4385 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sat, 19 Dec 2026 06:02:27 +0000
Subject: [PATCH] cronie: upgrade 1.7.2 -> 1.8.0

$ VISUAL='echo "* * * * *" >>' crontab -e </dev/null
    Do you want to retry the same edit? (Y/N) Do you want to ...

   -P         inherit PATH from environment instead of using default value
                  of "/usr/bin:/bin"

    4294967296 * * * * cmd

  was accepted by 'crontab -T' and scheduled at minute 0, and a step
  such as */4294967297 became */1. Reject values that do not fit an int
  so they are reported as syntax errors.

  This reverts commit c640f4f39e5c20995e960e4b954cd0574a96c028.
---
 .../cronie/cronie/crond_pam_config.patch      |  3 +-
 .../make_error_func_prototype_complete.patch  | 41 -------------------
 .../{cronie_1.7.2.bb => cronie_1.8.0.bb}      |  6 +--
 3 files changed, 4 insertions(+), 46 deletions(-)
 delete mode 100644 meta/recipes-extended/cronie/cronie/make_error_func_prototype_complete.patch
 rename meta/recipes-extended/cronie/{cronie_1.7.2.bb => cronie_1.8.0.bb} (95%)

diff --git a/meta/recipes-extended/cronie/cronie/crond_pam_config.patch b/meta/recipes-extended/cronie/cronie/crond_pam_config.patch
index 464d1470e3..4cbaa23aba 100644
--- a/meta/recipes-extended/cronie/cronie/crond_pam_config.patch
+++ b/meta/recipes-extended/cronie/cronie/crond_pam_config.patch
@@ -1,4 +1,4 @@
-From f5b325cba73018e5be984570fd4e680e59e7865d Mon Sep 17 00:00:00 2001
+From 65f78a2182141571a0f297db352ef9200377165a Mon Sep 17 00:00:00 2001
 From: Wenzong Fan <wenzong.fan@windriver.com>
 Date: Wed, 20 Jul 2011 02:42:28 +0000
 Subject: [PATCH] cronie: enable PAM support for cronie
@@ -9,7 +9,6 @@ configure files instead.
 Upstream-Status: Pending
 
 Signed-off-by: Wenzong Fan <wenzong.fan@windriver.com>
-
 ---
  pam/crond | 6 +++---
  1 file changed, 3 insertions(+), 3 deletions(-)
diff --git a/meta/recipes-extended/cronie/cronie/make_error_func_prototype_complete.patch b/meta/recipes-extended/cronie/cronie/make_error_func_prototype_complete.patch
deleted file mode 100644
index 71f0153ec6..0000000000
--- a/meta/recipes-extended/cronie/cronie/make_error_func_prototype_complete.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 09c630c654b2aeff06a90a412cce0a60ab4955a4 Mon Sep 17 00:00:00 2001
-From: Tomas Mraz <tmraz@fedoraproject.org>
-Date: Mon, 18 Nov 2024 21:02:30 +0100
-Subject: [PATCH] load_entry(): Make error_func prototype complete
-
-Fixes #193
-
-Upstream-Status: Backport [https://github.com/cronie-crond/cronie/commit/09c630c654b2aeff06a90a412cce0a60ab4955a4]
-
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- src/entry.c | 2 +-
- src/funcs.h | 2 +-
- 2 files changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/src/entry.c b/src/entry.c
-index 586eb9d..a2077e8 100644
---- a/src/entry.c
-+++ b/src/entry.c
-@@ -90,7 +90,7 @@ void free_entry(entry * e) {
- /* return NULL if eof or syntax error occurs;
-  * otherwise return a pointer to a new entry.
-  */
--entry *load_entry(FILE * file, void (*error_func) (), struct passwd *pw,
-+entry *load_entry(FILE * file, void (*error_func) (const char *), struct passwd *pw,
- 	char **envp) {
- 	/* this function reads one crontab entry -- the next -- from a file.
- 	 * it skips any leading blank lines, ignores comments, and returns
-diff --git a/src/funcs.h b/src/funcs.h
-index 427e027..f28d634 100644
---- a/src/funcs.h
-+++ b/src/funcs.h
-@@ -89,7 +89,7 @@ char		*env_get(const char *, char **),
- user		*load_user(int, struct passwd *, const char *, const char *, const char *),
- 		*find_user(cron_db *, const char *, const char *);
- 
--entry		*load_entry(FILE *, void (*)(), struct passwd *, char **);
-+entry		*load_entry(FILE *, void (*)(const char *), struct passwd *, char **);
- 
- FILE		*cron_popen(char *, const char *, struct passwd *, char **);
- 
diff --git a/meta/recipes-extended/cronie/cronie_1.7.2.bb b/meta/recipes-extended/cronie/cronie_1.8.0.bb
similarity index 95%
rename from meta/recipes-extended/cronie/cronie_1.7.2.bb
rename to meta/recipes-extended/cronie/cronie_1.8.0.bb
index 286e4571e6..7276b89bb3 100644
--- a/meta/recipes-extended/cronie/cronie_1.7.2.bb
+++ b/meta/recipes-extended/cronie/cronie_1.8.0.bb
@@ -17,16 +17,16 @@ SECTION = "utils"
 GITHUB_BASE_URI = "https://github.com/cronie-crond/${BPN}/releases/"
 
 SRC_URI = "${GITHUB_BASE_URI}/download/cronie-${PV}/cronie-${PV}.tar.gz \
-           file://make_error_func_prototype_complete.patch \
            file://crond.init \
            file://crontab \
            file://crond.service \
-           ${@bb.utils.contains('DISTRO_FEATURES', 'pam', '${PAM_SRC_URI}', '', d)}"
+           ${@bb.utils.contains('DISTRO_FEATURES', 'pam', '${PAM_SRC_URI}', '', d)} \
+           "
 
 PAM_SRC_URI = "file://crond_pam_config.patch"
 PAM_DEPS = "libpam libpam-runtime pam-plugin-access pam-plugin-loginuid"
 
-SRC_URI[sha256sum] = "f1da374a15ba7605cf378347f96bc8b678d3d7c0765269c8242cfe5b0789c571"
+SRC_URI[sha256sum] = "5092c8604390df268965495198a809e7c76577156d747355cfe3ee2c6535d70b"
 
 inherit autotools update-rc.d useradd systemd github-releases
 UPSTREAM_CHECK_REGEX = "releases/tag/cronie-(?P<pver>\d+(\.\d+)+)"
-- 
2.47.1


--===============8043622518746094070==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/cronie/cronie-dbg: PV changed from "1.7.2" to "1.8.0"
packages/x86-64-v3-poky-linux/cronie/cronie-dbg: PKGSIZE changed from 474728 to 492424 (+4%)
packages/x86-64-v3-poky-linux/cronie/cronie-dbg: PKGV changed from 1.7.2 [default] to 1.8.0 [default]
packages/x86-64-v3-poky-linux/cronie/cronie-dev: PV changed from "1.7.2" to "1.8.0"
packages/x86-64-v3-poky-linux/cronie/cronie-dev: PKGV changed from 1.7.2 [default] to 1.8.0 [default]
packages/x86-64-v3-poky-linux/cronie/cronie-doc: PV changed from "1.7.2" to "1.8.0"
packages/x86-64-v3-poky-linux/cronie/cronie-doc: PKGSIZE changed from 32091 to 32545 (+1%)
packages/x86-64-v3-poky-linux/cronie/cronie-doc: PKGV changed from 1.7.2 [default] to 1.8.0 [default]
packages/x86-64-v3-poky-linux/cronie/cronie-locale: PV changed from "1.7.2" to "1.8.0"
packages/x86-64-v3-poky-linux/cronie/cronie-locale: PKGV changed from 1.7.2 [default] to 1.8.0 [default]
packages/x86-64-v3-poky-linux/cronie/cronie-src: FILELIST: directory renamed /usr/src/debug/cronie/1.7.2/src -> /usr/src/debug/cronie/1.8.0/src, directory renamed /usr/src/debug/cronie/1.7.2 -> /usr/src/debug/cronie/1.8.0
packages/x86-64-v3-poky-linux/cronie/cronie-src: PV changed from "1.7.2" to "1.8.0"
packages/x86-64-v3-poky-linux/cronie/cronie-src: PKGSIZE changed from 189072 to 195968 (+4%)
packages/x86-64-v3-poky-linux/cronie/cronie-src: PKGV changed from 1.7.2 [default] to 1.8.0 [default]
packages/x86-64-v3-poky-linux/cronie/cronie-staticdev: PV changed from "1.7.2" to "1.8.0"
packages/x86-64-v3-poky-linux/cronie/cronie-staticdev: PKGV changed from 1.7.2 [default] to 1.8.0 [default]
packages/x86-64-v3-poky-linux/cronie/cronie: PV changed from "1.7.2" to "1.8.0"
packages/x86-64-v3-poky-linux/cronie/cronie: PKGSIZE changed from 173398 to 189782 (+9%)
packages/x86-64-v3-poky-linux/cronie/cronie: PKGV changed from 1.7.2 [default] to 1.8.0 [default]
packages/x86-64-v3-poky-linux/cronie: PV changed from "1.7.2" to "1.8.0"
packages/x86-64-v3-poky-linux/cronie: PKGV changed from 1.7.2 [default] to 1.8.0 [default]
packages/x86-64-v3-poky-linux/cronie: SRC_URI changed from "https://github.com/cronie-crond/cronie/releases//download/cronie-1.7.2/cronie-1.7.2.tar.gz file://make_error_func_prototype_complete.patch file://crond.init file://crontab file://crond.service file://crond_pam_config.patch" to "https://github.com/cronie-crond/cronie/releases//download/cronie-1.8.0/cronie-1.8.0.tar.gz file://crond.init file://crontab file://crond.service file://crond_pam_config.patch"

--===============8043622518746094070==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="cronie-changelog.txt"

$ VISUAL='echo "* * * * *" >>' crontab -e </dev/null
    Do you want to retry the same edit? (Y/N) Do you want to ...

   -P         inherit PATH from environment instead of using default value
                  of "/usr/bin:/bin"

    4294967296 * * * * cmd

  was accepted by 'crontab -T' and scheduled at minute 0, and a step
  such as */4294967297 became */1. Reject values that do not fit an int
  so they are reported as syntax errors.

  This reverts commit c640f4f39e5c20995e960e4b954cd0574a96c028.

--===============8043622518746094070==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-cronie-upgrade-1.7.2-1.8.0.patch"

RnJvbSAwY2E2YTljMTFlYzE2YTBjZjdlY2QyZDNmYWE0NGFkYTQ2Y2E0Mzg1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFNhdCwgMTkgRGVjIDIwMjYgMDY6MDI6MjcgKzAwMDAKU3ViamVjdDogW1BBVENIXSBj
cm9uaWU6IHVwZ3JhZGUgMS43LjIgLT4gMS44LjAKCiQgVklTVUFMPSdlY2hvICIqICogKiAqICoi
ID4+JyBjcm9udGFiIC1lIDwvZGV2L251bGwKICAgIERvIHlvdSB3YW50IHRvIHJldHJ5IHRoZSBz
YW1lIGVkaXQ/IChZL04pIERvIHlvdSB3YW50IHRvIC4uLgoKICAgLVAgICAgICAgICBpbmhlcml0
IFBBVEggZnJvbSBlbnZpcm9ubWVudCBpbnN0ZWFkIG9mIHVzaW5nIGRlZmF1bHQgdmFsdWUKICAg
ICAgICAgICAgICAgICAgb2YgIi91c3IvYmluOi9iaW4iCgogICAgNDI5NDk2NzI5NiAqICogKiAq
IGNtZAoKICB3YXMgYWNjZXB0ZWQgYnkgJ2Nyb250YWIgLVQnIGFuZCBzY2hlZHVsZWQgYXQgbWlu
dXRlIDAsIGFuZCBhIHN0ZXAKICBzdWNoIGFzICovNDI5NDk2NzI5NyBiZWNhbWUgKi8xLiBSZWpl
Y3QgdmFsdWVzIHRoYXQgZG8gbm90IGZpdCBhbiBpbnQKICBzbyB0aGV5IGFyZSByZXBvcnRlZCBh
cyBzeW50YXggZXJyb3JzLgoKICBUaGlzIHJldmVydHMgY29tbWl0IGM2NDBmNGYzOWU1YzIwOTk1
ZTk2MGU0Yjk1NGNkMDU3NGE5NmMwMjguCi0tLQogLi4uL2Nyb25pZS9jcm9uaWUvY3JvbmRfcGFt
X2NvbmZpZy5wYXRjaCAgICAgIHwgIDMgKy0KIC4uLi9tYWtlX2Vycm9yX2Z1bmNfcHJvdG90eXBl
X2NvbXBsZXRlLnBhdGNoICB8IDQxIC0tLS0tLS0tLS0tLS0tLS0tLS0KIC4uLi97Y3JvbmllXzEu
Ny4yLmJiID0+IGNyb25pZV8xLjguMC5iYn0gICAgICB8ICA2ICstLQogMyBmaWxlcyBjaGFuZ2Vk
LCA0IGluc2VydGlvbnMoKyksIDQ2IGRlbGV0aW9ucygtKQogZGVsZXRlIG1vZGUgMTAwNjQ0IG1l
dGEvcmVjaXBlcy1leHRlbmRlZC9jcm9uaWUvY3JvbmllL21ha2VfZXJyb3JfZnVuY19wcm90b3R5
cGVfY29tcGxldGUucGF0Y2gKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvY3JvbmllL3tj
cm9uaWVfMS43LjIuYmIgPT4gY3JvbmllXzEuOC4wLmJifSAoOTUlKQoKZGlmZiAtLWdpdCBhL21l
dGEvcmVjaXBlcy1leHRlbmRlZC9jcm9uaWUvY3JvbmllL2Nyb25kX3BhbV9jb25maWcucGF0Y2gg
Yi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvY3JvbmllL2Nyb25pZS9jcm9uZF9wYW1fY29uZmlnLnBh
dGNoCmluZGV4IDQ2NGQxNDcwZTMuLjRjYmFhMjNhYmEgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBl
cy1leHRlbmRlZC9jcm9uaWUvY3JvbmllL2Nyb25kX3BhbV9jb25maWcucGF0Y2gKKysrIGIvbWV0
YS9yZWNpcGVzLWV4dGVuZGVkL2Nyb25pZS9jcm9uaWUvY3JvbmRfcGFtX2NvbmZpZy5wYXRjaApA
QCAtMSw0ICsxLDQgQEAKLUZyb20gZjViMzI1Y2JhNzMwMThlNWJlOTg0NTcwZmQ0ZTY4MGU1OWU3
ODY1ZCBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gNjVmNzhhMjE4MjE0MTU3MWEwZjI5
N2RiMzUyZWY5MjAwMzc3MTY1YSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IFdlbnpv
bmcgRmFuIDx3ZW56b25nLmZhbkB3aW5kcml2ZXIuY29tPgogRGF0ZTogV2VkLCAyMCBKdWwgMjAx
MSAwMjo0MjoyOCArMDAwMAogU3ViamVjdDogW1BBVENIXSBjcm9uaWU6IGVuYWJsZSBQQU0gc3Vw
cG9ydCBmb3IgY3JvbmllCkBAIC05LDcgKzksNiBAQCBjb25maWd1cmUgZmlsZXMgaW5zdGVhZC4K
IFVwc3RyZWFtLVN0YXR1czogUGVuZGluZwogCiBTaWduZWQtb2ZmLWJ5OiBXZW56b25nIEZhbiA8
d2Vuem9uZy5mYW5Ad2luZHJpdmVyLmNvbT4KLQogLS0tCiAgcGFtL2Nyb25kIHwgNiArKystLS0K
ICAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQpkaWZmIC0t
Z2l0IGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2Nyb25pZS9jcm9uaWUvbWFrZV9lcnJvcl9mdW5j
X3Byb3RvdHlwZV9jb21wbGV0ZS5wYXRjaCBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9jcm9uaWUv
Y3JvbmllL21ha2VfZXJyb3JfZnVuY19wcm90b3R5cGVfY29tcGxldGUucGF0Y2gKZGVsZXRlZCBm
aWxlIG1vZGUgMTAwNjQ0CmluZGV4IDcxZjAxNTNlYzYuLjAwMDAwMDAwMDAKLS0tIGEvbWV0YS9y
ZWNpcGVzLWV4dGVuZGVkL2Nyb25pZS9jcm9uaWUvbWFrZV9lcnJvcl9mdW5jX3Byb3RvdHlwZV9j
b21wbGV0ZS5wYXRjaAorKysgL2Rldi9udWxsCkBAIC0xLDQxICswLDAgQEAKLUZyb20gMDljNjMw
YzY1NGIyYWVmZjA2YTkwYTQxMmNjZTBhNjBhYjQ5NTVhNCBNb24gU2VwIDE3IDAwOjAwOjAwIDIw
MDEKLUZyb206IFRvbWFzIE1yYXogPHRtcmF6QGZlZG9yYXByb2plY3Qub3JnPgotRGF0ZTogTW9u
LCAxOCBOb3YgMjAyNCAyMTowMjozMCArMDEwMAotU3ViamVjdDogW1BBVENIXSBsb2FkX2VudHJ5
KCk6IE1ha2UgZXJyb3JfZnVuYyBwcm90b3R5cGUgY29tcGxldGUKLQotRml4ZXMgIzE5MwotCi1V
cHN0cmVhbS1TdGF0dXM6IEJhY2twb3J0IFtodHRwczovL2dpdGh1Yi5jb20vY3JvbmllLWNyb25k
L2Nyb25pZS9jb21taXQvMDljNjMwYzY1NGIyYWVmZjA2YTkwYTQxMmNjZTBhNjBhYjQ5NTVhNF0K
LQotU2lnbmVkLW9mZi1ieTogS2hlbSBSYWogPHJhai5raGVtQGdtYWlsLmNvbT4KLS0tLQotIHNy
Yy9lbnRyeS5jIHwgMiArLQotIHNyYy9mdW5jcy5oIHwgMiArLQotIDIgZmlsZXMgY2hhbmdlZCwg
MiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQotCi1kaWZmIC0tZ2l0IGEvc3JjL2VudHJ5
LmMgYi9zcmMvZW50cnkuYwotaW5kZXggNTg2ZWI5ZC4uYTIwNzdlOCAxMDA2NDQKLS0tLSBhL3Ny
Yy9lbnRyeS5jCi0rKysgYi9zcmMvZW50cnkuYwotQEAgLTkwLDcgKzkwLDcgQEAgdm9pZCBmcmVl
X2VudHJ5KGVudHJ5ICogZSkgewotIC8qIHJldHVybiBOVUxMIGlmIGVvZiBvciBzeW50YXggZXJy
b3Igb2NjdXJzOwotICAqIG90aGVyd2lzZSByZXR1cm4gYSBwb2ludGVyIHRvIGEgbmV3IGVudHJ5
LgotICAqLwotLWVudHJ5ICpsb2FkX2VudHJ5KEZJTEUgKiBmaWxlLCB2b2lkICgqZXJyb3JfZnVu
YykgKCksIHN0cnVjdCBwYXNzd2QgKnB3LAotK2VudHJ5ICpsb2FkX2VudHJ5KEZJTEUgKiBmaWxl
LCB2b2lkICgqZXJyb3JfZnVuYykgKGNvbnN0IGNoYXIgKiksIHN0cnVjdCBwYXNzd2QgKnB3LAot
IAljaGFyICoqZW52cCkgewotIAkvKiB0aGlzIGZ1bmN0aW9uIHJlYWRzIG9uZSBjcm9udGFiIGVu
dHJ5IC0tIHRoZSBuZXh0IC0tIGZyb20gYSBmaWxlLgotIAkgKiBpdCBza2lwcyBhbnkgbGVhZGlu
ZyBibGFuayBsaW5lcywgaWdub3JlcyBjb21tZW50cywgYW5kIHJldHVybnMKLWRpZmYgLS1naXQg
YS9zcmMvZnVuY3MuaCBiL3NyYy9mdW5jcy5oCi1pbmRleCA0MjdlMDI3Li5mMjhkNjM0IDEwMDY0
NAotLS0tIGEvc3JjL2Z1bmNzLmgKLSsrKyBiL3NyYy9mdW5jcy5oCi1AQCAtODksNyArODksNyBA
QCBjaGFyCQkqZW52X2dldChjb25zdCBjaGFyICosIGNoYXIgKiopLAotIHVzZXIJCSpsb2FkX3Vz
ZXIoaW50LCBzdHJ1Y3QgcGFzc3dkICosIGNvbnN0IGNoYXIgKiwgY29uc3QgY2hhciAqLCBjb25z
dCBjaGFyICopLAotIAkJKmZpbmRfdXNlcihjcm9uX2RiICosIGNvbnN0IGNoYXIgKiwgY29uc3Qg
Y2hhciAqKTsKLSAKLS1lbnRyeQkJKmxvYWRfZW50cnkoRklMRSAqLCB2b2lkICgqKSgpLCBzdHJ1
Y3QgcGFzc3dkICosIGNoYXIgKiopOwotK2VudHJ5CQkqbG9hZF9lbnRyeShGSUxFICosIHZvaWQg
KCopKGNvbnN0IGNoYXIgKiksIHN0cnVjdCBwYXNzd2QgKiwgY2hhciAqKik7Ci0gCi0gRklMRQkJ
KmNyb25fcG9wZW4oY2hhciAqLCBjb25zdCBjaGFyICosIHN0cnVjdCBwYXNzd2QgKiwgY2hhciAq
Kik7Ci0gCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvY3JvbmllL2Nyb25pZV8x
LjcuMi5iYiBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9jcm9uaWUvY3JvbmllXzEuOC4wLmJiCnNp
bWlsYXJpdHkgaW5kZXggOTUlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1leHRlbmRlZC9jcm9u
aWUvY3JvbmllXzEuNy4yLmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvY3Jvbmll
L2Nyb25pZV8xLjguMC5iYgppbmRleCAyODZlNDU3MWU2Li43Mjc2Yjg5YmIzIDEwMDY0NAotLS0g
YS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvY3JvbmllL2Nyb25pZV8xLjcuMi5iYgorKysgYi9tZXRh
L3JlY2lwZXMtZXh0ZW5kZWQvY3JvbmllL2Nyb25pZV8xLjguMC5iYgpAQCAtMTcsMTYgKzE3LDE2
IEBAIFNFQ1RJT04gPSAidXRpbHMiCiBHSVRIVUJfQkFTRV9VUkkgPSAiaHR0cHM6Ly9naXRodWIu
Y29tL2Nyb25pZS1jcm9uZC8ke0JQTn0vcmVsZWFzZXMvIgogCiBTUkNfVVJJID0gIiR7R0lUSFVC
X0JBU0VfVVJJfS9kb3dubG9hZC9jcm9uaWUtJHtQVn0vY3JvbmllLSR7UFZ9LnRhci5neiBcCi0g
ICAgICAgICAgIGZpbGU6Ly9tYWtlX2Vycm9yX2Z1bmNfcHJvdG90eXBlX2NvbXBsZXRlLnBhdGNo
IFwKICAgICAgICAgICAgZmlsZTovL2Nyb25kLmluaXQgXAogICAgICAgICAgICBmaWxlOi8vY3Jv
bnRhYiBcCiAgICAgICAgICAgIGZpbGU6Ly9jcm9uZC5zZXJ2aWNlIFwKLSAgICAgICAgICAgJHtA
YmIudXRpbHMuY29udGFpbnMoJ0RJU1RST19GRUFUVVJFUycsICdwYW0nLCAnJHtQQU1fU1JDX1VS
SX0nLCAnJywgZCl9IgorICAgICAgICAgICAke0BiYi51dGlscy5jb250YWlucygnRElTVFJPX0ZF
QVRVUkVTJywgJ3BhbScsICcke1BBTV9TUkNfVVJJfScsICcnLCBkKX0gXAorICAgICAgICAgICAi
CiAKIFBBTV9TUkNfVVJJID0gImZpbGU6Ly9jcm9uZF9wYW1fY29uZmlnLnBhdGNoIgogUEFNX0RF
UFMgPSAibGlicGFtIGxpYnBhbS1ydW50aW1lIHBhbS1wbHVnaW4tYWNjZXNzIHBhbS1wbHVnaW4t
bG9naW51aWQiCiAKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICJmMWRhMzc0YTE1YmE3NjA1Y2YzNzgz
NDdmOTZiYzhiNjc4ZDNkN2MwNzY1MjY5YzgyNDJjZmU1YjA3ODljNTcxIgorU1JDX1VSSVtzaGEy
NTZzdW1dID0gIjUwOTJjODYwNDM5MGRmMjY4OTY1NDk1MTk4YTgwOWU3Yzc2NTc3MTU2ZDc0NzM1
NWNmZTNlZTJjNjUzNWQ3MGIiCiAKIGluaGVyaXQgYXV0b3Rvb2xzIHVwZGF0ZS1yYy5kIHVzZXJh
ZGQgc3lzdGVtZCBnaXRodWItcmVsZWFzZXMKIFVQU1RSRUFNX0NIRUNLX1JFR0VYID0gInJlbGVh
c2VzL3RhZy9jcm9uaWUtKD9QPHB2ZXI+XGQrKFwuXGQrKSspIgotLSAKMi40Ny4xCgo=

--===============8043622518746094070==--
