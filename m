Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3175.1796407237584779216
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=UQ+qZ1YR;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=LzMYAjmI;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2423751be-18a16f31-b273-4239-9a52-c1fc5809e05d-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407251;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=bEf6Tzkgs70PhWgyXuOIkMFzhqKXmAdfMaFQZKQTW6A=;
	b=UQ+qZ1YRtgQA6i2a1fE5OVnlhGjVvnOUw3JZGtb5i2/k8ME18DTHTJlk84khqOlb
	MnfBcnPAXEdtugYfjStqLd2t1yA9RbeljxDaW90v8W7maA1OP8GxiwMe2J1GfUA7Wqe
	c5zae51+p+8qDfFVSQJUyBCO7bKIfu7hkKpqI68o=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407251;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=bEf6Tzkgs70PhWgyXuOIkMFzhqKXmAdfMaFQZKQTW6A=;
	b=LzMYAjmIPQRjogpPS1aR3G3Ql5IKFdR69flwDqBjakkx6Qivy5o5XxQubH4PF4ho
	XOk5jJfRncOFhQitPSTTtSavxaZwj9UqfEHZEQeEiYimNJ2Q4i/ZtMzMnkKUbv6igfY
	Rmui3z62HFLLWYA0vFq67Ph0My3WxTZUEbmcjMys=
Content-Type: multipart/mixed; boundary="===============2184799393134584168=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Sai Sireesha T <saisireesha.t@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] sysstat: upgrading to 12.8.1 SUCCEEDED
Message-ID: <010101a2423751be-18a16f31-b273-4239-9a52-c1fc5809e05d-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:51 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252068

--===============2184799393134584168==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *sysstat* to *12.8.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-sysstat-upgrade-12.8.0-12.8.1.patch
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
From 4c537d144bd1cb054bd70d07426bf6def11b6f21 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 15:35:13 +0000
Subject: [PATCH] sysstat: upgrade 12.8.0 -> 12.8.1

2026/11/15: Version 12.8.1 - Sebastien Godard (sysstat <at> orange.fr)
---
 .../0001-configure.in-remove-check-for-chkconfig.patch      | 6 +++---
 .../sysstat/{sysstat_12.8.0.bb => sysstat_12.8.1.bb}        | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)
 rename meta/recipes-extended/sysstat/{sysstat_12.8.0.bb => sysstat_12.8.1.bb} (98%)

diff --git a/meta/recipes-extended/sysstat/sysstat/0001-configure.in-remove-check-for-chkconfig.patch b/meta/recipes-extended/sysstat/sysstat/0001-configure.in-remove-check-for-chkconfig.patch
index 3bbf769929..ab2e50de2f 100644
--- a/meta/recipes-extended/sysstat/sysstat/0001-configure.in-remove-check-for-chkconfig.patch
+++ b/meta/recipes-extended/sysstat/sysstat/0001-configure.in-remove-check-for-chkconfig.patch
@@ -1,4 +1,4 @@
-From 7df414e3a4919d6bc68728ea593d00098ef1fc13 Mon Sep 17 00:00:00 2001
+From 4b2f4f912ad300a50617ae77603718ee5069a4c7 Mon Sep 17 00:00:00 2001
 From: Wenlin Kang <wenlin.kang@windriver.com>
 Date: Tue, 5 Nov 2019 16:16:44 +0800
 Subject: [PATCH] configure.ac: remove check for chkconfig
@@ -13,10 +13,10 @@ Signed-off-by: Wenlin Kang <wenlin.kang@windriver.com>
  1 file changed, 2 insertions(+), 1 deletion(-)
 
 diff --git a/configure.ac b/configure.ac
-index 17507ea9..a08d717b 100644
+index 834ec262..d47e11e2 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -42,7 +42,8 @@ AC_SUBST(VER_JSON)
+@@ -44,7 +44,8 @@ AC_SUBST(VER_NDJSON)
  AC_SUBST(VER_XML)
  
  AC_PATH_PROG(PATH_CP, cp)
diff --git a/meta/recipes-extended/sysstat/sysstat_12.8.0.bb b/meta/recipes-extended/sysstat/sysstat_12.8.1.bb
similarity index 98%
rename from meta/recipes-extended/sysstat/sysstat_12.8.0.bb
rename to meta/recipes-extended/sysstat/sysstat_12.8.1.bb
index d5a9b48491..eabc87aa88 100644
--- a/meta/recipes-extended/sysstat/sysstat_12.8.0.bb
+++ b/meta/recipes-extended/sysstat/sysstat_12.8.1.bb
@@ -12,7 +12,7 @@ SRC_URI = "git://github.com/sysstat/sysstat.git;protocol=https;branch=master;tag
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=a23a74b3f4caf9616230789d94217acb"
 
-SRCREV = "ffabe8175aa9a7aa056380c66ed3648e50c1967d"
+SRCREV = "a0929c04249a015a924399e87a3fd06045d81846"
 
 DEPENDS += "base-passwd xz-native"
 
-- 
2.47.1


--===============2184799393134584168==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-sysstat-upgrade-12.8.0-12.8.1.patch"

RnJvbSA0YzUzN2QxNDRiZDFjYjA1NGJkNzBkMDc0MjZiZjZkZWYxMWI2ZjIxIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNTozNToxMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHN5
c3N0YXQ6IHVwZ3JhZGUgMTIuOC4wIC0+IDEyLjguMQoKMjAyNi8xMS8xNTogVmVyc2lvbiAxMi44
LjEgLSBTZWJhc3RpZW4gR29kYXJkIChzeXNzdGF0IDxhdD4gb3JhbmdlLmZyKQotLS0KIC4uLi8w
MDAxLWNvbmZpZ3VyZS5pbi1yZW1vdmUtY2hlY2stZm9yLWNoa2NvbmZpZy5wYXRjaCAgICAgIHwg
NiArKystLS0KIC4uLi9zeXNzdGF0L3tzeXNzdGF0XzEyLjguMC5iYiA9PiBzeXNzdGF0XzEyLjgu
MS5iYn0gICAgICAgIHwgMiArLQogMiBmaWxlcyBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDQg
ZGVsZXRpb25zKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3N5c3N0YXQve3N5c3N0
YXRfMTIuOC4wLmJiID0+IHN5c3N0YXRfMTIuOC4xLmJifSAoOTglKQoKZGlmZiAtLWdpdCBhL21l
dGEvcmVjaXBlcy1leHRlbmRlZC9zeXNzdGF0L3N5c3N0YXQvMDAwMS1jb25maWd1cmUuaW4tcmVt
b3ZlLWNoZWNrLWZvci1jaGtjb25maWcucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvc3lz
c3RhdC9zeXNzdGF0LzAwMDEtY29uZmlndXJlLmluLXJlbW92ZS1jaGVjay1mb3ItY2hrY29uZmln
LnBhdGNoCmluZGV4IDNiYmY3Njk5MjkuLmFiMmU1MGRlMmYgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1leHRlbmRlZC9zeXNzdGF0L3N5c3N0YXQvMDAwMS1jb25maWd1cmUuaW4tcmVtb3ZlLWNo
ZWNrLWZvci1jaGtjb25maWcucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL3N5c3N0
YXQvc3lzc3RhdC8wMDAxLWNvbmZpZ3VyZS5pbi1yZW1vdmUtY2hlY2stZm9yLWNoa2NvbmZpZy5w
YXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gN2RmNDE0ZTNhNDkxOWQ2YmM2ODcyOGVhNTkzZDAw
MDk4ZWYxZmMxMyBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gNGIyZjRmOTEyYWQzMDBh
NTA2MTdhZTc3NjAzNzE4ZWU1MDY5YTRjNyBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206
IFdlbmxpbiBLYW5nIDx3ZW5saW4ua2FuZ0B3aW5kcml2ZXIuY29tPgogRGF0ZTogVHVlLCA1IE5v
diAyMDE5IDE2OjE2OjQ0ICswODAwCiBTdWJqZWN0OiBbUEFUQ0hdIGNvbmZpZ3VyZS5hYzogcmVt
b3ZlIGNoZWNrIGZvciBjaGtjb25maWcKQEAgLTEzLDEwICsxMywxMCBAQCBTaWduZWQtb2ZmLWJ5
OiBXZW5saW4gS2FuZyA8d2VubGluLmthbmdAd2luZHJpdmVyLmNvbT4KICAxIGZpbGUgY2hhbmdl
ZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCiAKIGRpZmYgLS1naXQgYS9jb25maWd1
cmUuYWMgYi9jb25maWd1cmUuYWMKLWluZGV4IDE3NTA3ZWE5Li5hMDhkNzE3YiAxMDA2NDQKK2lu
ZGV4IDgzNGVjMjYyLi5kNDdlMTFlMiAxMDA2NDQKIC0tLSBhL2NvbmZpZ3VyZS5hYwogKysrIGIv
Y29uZmlndXJlLmFjCi1AQCAtNDIsNyArNDIsOCBAQCBBQ19TVUJTVChWRVJfSlNPTikKK0BAIC00
NCw3ICs0NCw4IEBAIEFDX1NVQlNUKFZFUl9OREpTT04pCiAgQUNfU1VCU1QoVkVSX1hNTCkKICAK
ICBBQ19QQVRIX1BST0coUEFUSF9DUCwgY3ApCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0
ZW5kZWQvc3lzc3RhdC9zeXNzdGF0XzEyLjguMC5iYiBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9z
eXNzdGF0L3N5c3N0YXRfMTIuOC4xLmJiCnNpbWlsYXJpdHkgaW5kZXggOTglCnJlbmFtZSBmcm9t
IG1ldGEvcmVjaXBlcy1leHRlbmRlZC9zeXNzdGF0L3N5c3N0YXRfMTIuOC4wLmJiCnJlbmFtZSB0
byBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvc3lzc3RhdC9zeXNzdGF0XzEyLjguMS5iYgppbmRleCBk
NWE5YjQ4NDkxLi5lYWJjODdhYTg4IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQv
c3lzc3RhdC9zeXNzdGF0XzEyLjguMC5iYgorKysgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvc3lz
c3RhdC9zeXNzdGF0XzEyLjguMS5iYgpAQCAtMTIsNyArMTIsNyBAQCBTUkNfVVJJID0gImdpdDov
L2dpdGh1Yi5jb20vc3lzc3RhdC9zeXNzdGF0LmdpdDtwcm90b2NvbD1odHRwczticmFuY2g9bWFz
dGVyO3RhZwogCiBMSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6Ly9DT1BZSU5HO21kNT1hMjNhNzRi
M2Y0Y2FmOTYxNjIzMDc4OWQ5NDIxN2FjYiIKIAotU1JDUkVWID0gImZmYWJlODE3NWFhOWE3YWEw
NTYzODBjNjZlZDM2NDhlNTBjMTk2N2QiCitTUkNSRVYgPSAiYTA5MjljMDQyNDlhMDE1YTkyNDM5
OWU4N2EzZmQwNjA0NWQ4MTg0NiIKIAogREVQRU5EUyArPSAiYmFzZS1wYXNzd2QgeHotbmF0aXZl
IgogCi0tIAoyLjQ3LjEKCg==

--===============2184799393134584168==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="sysstat-changelog.txt"

2026/11/15: Version 12.8.1 - Sebastien Godard (sysstat <at> orange.fr)

--===============2184799393134584168==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/sysstat: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat: SRC_URI changed from "git://github.com/sysstat/sysstat.git;protocol=https;branch=master;tag=v12.8.0 file://99_sysstat file://sysstat.service file://0001-configure.in-remove-check-for-chkconfig.patch" to "git://github.com/sysstat/sysstat.git;protocol=https;branch=master;tag=v12.8.1 file://99_sysstat file://sysstat.service file://0001-configure.in-remove-check-for-chkconfig.patch"
packages/x86-64-v3-poky-linux/sysstat: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-dbg: PKGSIZE changed from 2842000 to 2870552 (+1%)
packages/x86-64-v3-poky-linux/sysstat/sysstat-dbg: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-dbg: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-dev: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-dev: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-doc: PKGSIZE changed from 268643 to 271126 (+1%)
packages/x86-64-v3-poky-linux/sysstat/sysstat-doc: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-doc: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-af: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-af: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-be: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-be: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-cs: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-cs: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-da: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-da: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-de: PKGSIZE changed from 16005 to 16232 (+1%)
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-de: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-de: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-eo: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-eo: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-es: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-es: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-eu: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-eu: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-fi: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-fi: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-fr: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-fr: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-fur: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-fur: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-gl: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-gl: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-hr: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-hr: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-hu: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-hu: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-id: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-id: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-it: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-it: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ja: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ja: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ka: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ka: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ko: PKGSIZE changed from 16208 to 16445 (+1%)
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ko: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ko: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ky: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ky: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-lv: PKGSIZE changed from 15989 to 16278 (+2%)
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-lv: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-lv: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-mt: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-mt: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-nb: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-nb: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-nl: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-nl: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-nn: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-nn: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-pl: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-pl: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-pt-br: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-pt-br: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-pt: PKGSIZE changed from 16367 to 16536 (+1%)
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-pt: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-pt: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ro: PKGSIZE changed from 16755 to 16979 (+1%)
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ro: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ro: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ru: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-ru: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-sk: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-sk: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-sr: PKGSIZE changed from 19185 to 19245 (+0%)
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-sr: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-sr: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-sv: PKGSIZE changed from 15649 to 15851 (+1%)
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-sv: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-sv: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-tr: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-tr: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-uk: PKGSIZE changed from 19949 to 20191 (+1%)
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-uk: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-uk: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-vi: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-vi: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-zh-cn: PKGSIZE changed from 15221 to 15548 (+2%)
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-zh-cn: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-zh-cn: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-zh-tw: PKGSIZE changed from 5504 to 15205 (+176%)
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-zh-tw: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-zh-tw: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-src: PKGSIZE changed from 1986033 to 2004707 (+1%)
packages/x86-64-v3-poky-linux/sysstat/sysstat-src: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-src: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat-src: FILELIST: directory renamed /usr/src/debug/sysstat/12.8.0 -> /usr/src/debug/sysstat/12.8.1
packages/x86-64-v3-poky-linux/sysstat/sysstat-staticdev: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat-staticdev: PKGV changed from 12.8.0 [default] to 12.8.1 [default]
packages/x86-64-v3-poky-linux/sysstat/sysstat: PKGSIZE changed from 1087227 to 1103611 (+2%)
packages/x86-64-v3-poky-linux/sysstat/sysstat: PV changed from "12.8.0" to "12.8.1"
packages/x86-64-v3-poky-linux/sysstat/sysstat: PKGV changed from 12.8.0 [default] to 12.8.1 [default]

--===============2184799393134584168==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/sysstat/sysstat-locale-zh-tw: PKGSIZE changed from 5504 to 15205 (+176%)

--===============2184799393134584168==--
