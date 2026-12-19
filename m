Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10950.1797661076165295022
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 22:17:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=jyjEVhCZ;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=YiIOPCYq;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a28cf32796-ca60a698-87ba-466f-b09f-0c378b0a27ee-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797661075;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=NiGuCQkSYIrCEaxhaExaTgawm3wfh4op5GYioVkgetA=;
	b=jyjEVhCZ0WzvChcSF33r4syo+hDMpjjwOTAexzu5maRhekd7vfIqzlUGaPNmknDn
	9J9TOPsZ6F7Aqi+iMPHrdkOEyFetubfDrZ3xNq9Yv733HkRyhLq3l1i8K33KYQvyCbX
	EtDDvpF+OzI2yLg/+7LWwX8g9KNG3y364Aoddhyw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797661075;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=NiGuCQkSYIrCEaxhaExaTgawm3wfh4op5GYioVkgetA=;
	b=YiIOPCYqmw5lxkol3GA3HN+uR5mQwMtAtI8hh5Lw2ipTcILSVKxzfjbVF0ZCHuwu
	TIF6WEn6eKrPEXsWsX2vH4dmOaM7m61jsZqL3LxN4d/nuyuVL1Lkw2EiPOO7pZTynfF
	CrGce8ZKJJNWPhMyTW2V36C9zUm8prFs2em84g+w=
Content-Type: multipart/mixed; boundary="===============1177672380877962329=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libsolv: upgrading to 0.7.42 SUCCEEDED
Message-ID: <010101a28cf32796-ca60a698-87ba-466f-b09f-0c378b0a27ee-000000@us-west-2.amazonses.com>
Date: Sat, 19 Dec 2026 06:17:55 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.19-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 06:18:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253361

--===============1177672380877962329==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libsolv* to *0.7.42* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libsolv-upgrade-0.7.41-0.7.42.patch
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
From e1410fbbc63d88b9135c564681ff90355b2e994f Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sat, 19 Dec 2026 06:07:48 +0000
Subject: [PATCH] libsolv: upgrade 0.7.41 -> 0.7.42

Version 0.7.42
- selected bug fixes:
---
 .../recipes-extended/libsolv/libsolv/CVE-2026-48864.patch | 8 ++++----
 .../libsolv/{libsolv_0.7.41.bb => libsolv_0.7.42.bb}      | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)
 rename meta/recipes-extended/libsolv/{libsolv_0.7.41.bb => libsolv_0.7.42.bb} (96%)

diff --git a/meta/recipes-extended/libsolv/libsolv/CVE-2026-48864.patch b/meta/recipes-extended/libsolv/libsolv/CVE-2026-48864.patch
index 8a778bf9af..75f88ac27c 100644
--- a/meta/recipes-extended/libsolv/libsolv/CVE-2026-48864.patch
+++ b/meta/recipes-extended/libsolv/libsolv/CVE-2026-48864.patch
@@ -1,4 +1,4 @@
-From 6ba8fbf6603a7fcfdb1744df52d6f0c291f7b29f Mon Sep 17 00:00:00 2001
+From c48c410579d555e9fb5262d5a9d365231224922d Mon Sep 17 00:00:00 2001
 From: =?UTF-8?q?Petr=20P=C3=ADsa=C5=99?= <ppisar@redhat.com>
 Date: Tue, 5 May 2026 10:52:20 +0200
 Subject: [PATCH] Fix a buffer overflow when decompressing solv pages
@@ -36,10 +36,10 @@ Signed-off-by: SaiSireesha T <saisireesha.t@windriver.com>
  1 file changed, 4 insertions(+), 4 deletions(-)
 
 diff --git a/src/repopage.c b/src/repopage.c
-index a9a1c074b..0967979b8 100644
+index 62c05926..e85c1f6f 100644
 --- a/src/repopage.c
 +++ b/src/repopage.c
-@@ -779,8 +779,8 @@ repopagestore_load_page_range(Repopagestore *store, unsigned int pstart, unsigne
+@@ -781,8 +781,8 @@ repopagestore_load_page_range(Repopagestore *store, unsigned int pstart, unsigne
  	  if (compressed)
  	    {
  	      unsigned int out_len;
@@ -50,7 +50,7 @@ index a9a1c074b..0967979b8 100644
  	        {
  #ifdef DEBUG_PAGING
  	          fprintf(stderr, "can't decompress\n");
-@@ -947,8 +947,8 @@ repopagestore_read_or_setup_pages(Repopagestore *store, FILE *fp, unsigned int p
+@@ -951,8 +951,8 @@ repopagestore_read_or_setup_pages(Repopagestore *store, FILE *fp, unsigned int p
  	    }
  	  if (compressed)
  	    {
diff --git a/meta/recipes-extended/libsolv/libsolv_0.7.41.bb b/meta/recipes-extended/libsolv/libsolv_0.7.42.bb
similarity index 96%
rename from meta/recipes-extended/libsolv/libsolv_0.7.41.bb
rename to meta/recipes-extended/libsolv/libsolv_0.7.42.bb
index 6698b66b62..3b7bced4cb 100644
--- a/meta/recipes-extended/libsolv/libsolv_0.7.41.bb
+++ b/meta/recipes-extended/libsolv/libsolv_0.7.42.bb
@@ -13,7 +13,7 @@ SRC_URI = "git://github.com/openSUSE/libsolv.git;branch=master;protocol=https;ta
            file://run-ptest \
 "
 
-SRCREV = "fa356d93545033a9962dfa99c4685e6299932922"
+SRCREV = "3256b93366b5b80d20dd200eb3eb013477aea48d"
 
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+(\.\d+)+)"
 
-- 
2.47.1


--===============1177672380877962329==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libsolv: PV changed from "0.7.41" to "0.7.42"
packages/x86-64-v3-poky-linux/libsolv: PKGV changed from 0.7.41 [default] to 0.7.42 [default]
packages/x86-64-v3-poky-linux/libsolv: SRC_URI changed from "git://github.com/openSUSE/libsolv.git;branch=master;protocol=https;tag=0.7.41 file://CVE-2026-48864.patch file://run-ptest" to "git://github.com/openSUSE/libsolv.git;branch=master;protocol=https;tag=0.7.42 file://CVE-2026-48864.patch file://run-ptest"
packages/x86-64-v3-poky-linux/libsolv/libsolv-dbg: PKGSIZE changed from 3183544 to 3184824 (+0%)
packages/x86-64-v3-poky-linux/libsolv/libsolv-dbg: PV changed from "0.7.41" to "0.7.42"
packages/x86-64-v3-poky-linux/libsolv/libsolv-dbg: PKGV changed from 0.7.41 [default] to 0.7.42 [default]
packages/x86-64-v3-poky-linux/libsolv/libsolv-dev: PV changed from "0.7.41" to "0.7.42"
packages/x86-64-v3-poky-linux/libsolv/libsolv-dev: PKGV changed from 0.7.41 [default] to 0.7.42 [default]
packages/x86-64-v3-poky-linux/libsolv/libsolv-doc: PV changed from "0.7.41" to "0.7.42"
packages/x86-64-v3-poky-linux/libsolv/libsolv-doc: PKGV changed from 0.7.41 [default] to 0.7.42 [default]
packages/x86-64-v3-poky-linux/libsolv/libsolv-locale: PV changed from "0.7.41" to "0.7.42"
packages/x86-64-v3-poky-linux/libsolv/libsolv-locale: PKGV changed from 0.7.41 [default] to 0.7.42 [default]
packages/x86-64-v3-poky-linux/libsolv/libsolv-ptest: PKGSIZE changed from 161011 to 162373 (+1%)
packages/x86-64-v3-poky-linux/libsolv/libsolv-ptest: PV changed from "0.7.41" to "0.7.42"
packages/x86-64-v3-poky-linux/libsolv/libsolv-ptest: PKGV changed from 0.7.41 [default] to 0.7.42 [default]
packages/x86-64-v3-poky-linux/libsolv/libsolv-ptest: FILELIST: added "/usr/lib/libsolv/ptest/test/testcases/conda/trailing_underscore.t"
packages/x86-64-v3-poky-linux/libsolv/libsolv-src: PKGSIZE changed from 1710523 to 1711068 (+0%)
packages/x86-64-v3-poky-linux/libsolv/libsolv-src: PV changed from "0.7.41" to "0.7.42"
packages/x86-64-v3-poky-linux/libsolv/libsolv-src: PKGV changed from 0.7.41 [default] to 0.7.42 [default]
packages/x86-64-v3-poky-linux/libsolv/libsolv-src: FILELIST: directory renamed /usr/src/debug/libsolv/0.7.41/ext -> /usr/src/debug/libsolv/0.7.42/ext, directory renamed /usr/src/debug/libsolv/0.7.41/tools -> /usr/src/debug/libsolv/0.7.42/tools, directory renamed /usr/src/debug/libsolv/0.7.41/src -> /usr/src/debug/libsolv/0.7.42/src
packages/x86-64-v3-poky-linux/libsolv/libsolv-staticdev: PKGSIZE changed from 4613450 to 4615042 (+0%)
packages/x86-64-v3-poky-linux/libsolv/libsolv-staticdev: PV changed from "0.7.41" to "0.7.42"
packages/x86-64-v3-poky-linux/libsolv/libsolv-staticdev: PKGV changed from 0.7.41 [default] to 0.7.42 [default]
packages/x86-64-v3-poky-linux/libsolv/libsolv-tools: PV changed from "0.7.41" to "0.7.42"
packages/x86-64-v3-poky-linux/libsolv/libsolv-tools: PKGV changed from 0.7.41 [default] to 0.7.42 [default]
packages/x86-64-v3-poky-linux/libsolv/libsolv: PKGSIZE changed from 688064 to 692160 (+1%)
packages/x86-64-v3-poky-linux/libsolv/libsolv: PV changed from "0.7.41" to "0.7.42"
packages/x86-64-v3-poky-linux/libsolv/libsolv: PKGV changed from 0.7.41 [default] to 0.7.42 [default]
packages/x86-64-v3-poky-linux/libsolv/libsolvext: PV changed from "0.7.41" to "0.7.42"
packages/x86-64-v3-poky-linux/libsolv/libsolvext: PKGV changed from 0.7.41 [default] to 0.7.42 [default]

--===============1177672380877962329==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libsolv/libsolv-ptest: FILELIST: added "/usr/lib/libsolv/ptest/test/testcases/conda/trailing_underscore.t"

--===============1177672380877962329==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libsolv-changelog.txt"

Version 0.7.42
- selected bug fixes:

--===============1177672380877962329==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libsolv-upgrade-0.7.41-0.7.42.patch"

RnJvbSBlMTQxMGZiYmM2M2Q4OGI5MTM1YzU2NDY4MWZmOTAzNTViMmU5OTRmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFNhdCwgMTkgRGVjIDIwMjYgMDY6MDc6NDggKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJzb2x2OiB1cGdyYWRlIDAuNy40MSAtPiAwLjcuNDIKClZlcnNpb24gMC43LjQyCi0gc2VsZWN0
ZWQgYnVnIGZpeGVzOgotLS0KIC4uLi9yZWNpcGVzLWV4dGVuZGVkL2xpYnNvbHYvbGlic29sdi9D
VkUtMjAyNi00ODg2NC5wYXRjaCB8IDggKysrKy0tLS0KIC4uLi9saWJzb2x2L3tsaWJzb2x2XzAu
Ny40MS5iYiA9PiBsaWJzb2x2XzAuNy40Mi5iYn0gICAgICB8IDIgKy0KIDIgZmlsZXMgY2hhbmdl
ZCwgNSBpbnNlcnRpb25zKCspLCA1IGRlbGV0aW9ucygtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1l
eHRlbmRlZC9saWJzb2x2L3tsaWJzb2x2XzAuNy40MS5iYiA9PiBsaWJzb2x2XzAuNy40Mi5iYn0g
KDk2JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvbGlic29sdi9saWJzb2x2
L0NWRS0yMDI2LTQ4ODY0LnBhdGNoIGIvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2xpYnNvbHYvbGli
c29sdi9DVkUtMjAyNi00ODg2NC5wYXRjaAppbmRleCA4YTc3OGJmOWFmLi43NWY4OGFjMjdjIDEw
MDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvbGlic29sdi9saWJzb2x2L0NWRS0yMDI2
LTQ4ODY0LnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9saWJzb2x2L2xpYnNvbHYv
Q1ZFLTIwMjYtNDg4NjQucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDZiYThmYmY2NjAzYTdm
Y2ZkYjE3NDRkZjUyZDZmMGMyOTFmN2IyOWYgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9t
IGM0OGM0MTA1NzlkNTU1ZTlmYjUyNjJkNWE5ZDM2NTIzMTIyNDkyMmQgTW9uIFNlcCAxNyAwMDow
MDowMCAyMDAxCiBGcm9tOiA9P1VURi04P3E/UGV0cj0yMFA9QzM9QURzYT1DNT05OT89IDxwcGlz
YXJAcmVkaGF0LmNvbT4KIERhdGU6IFR1ZSwgNSBNYXkgMjAyNiAxMDo1MjoyMCArMDIwMAogU3Vi
amVjdDogW1BBVENIXSBGaXggYSBidWZmZXIgb3ZlcmZsb3cgd2hlbiBkZWNvbXByZXNzaW5nIHNv
bHYgcGFnZXMKQEAgLTM2LDEwICszNiwxMCBAQCBTaWduZWQtb2ZmLWJ5OiBTYWlTaXJlZXNoYSBU
IDxzYWlzaXJlZXNoYS50QHdpbmRyaXZlci5jb20+CiAgMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0
aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKIAogZGlmZiAtLWdpdCBhL3NyYy9yZXBvcGFnZS5jIGIv
c3JjL3JlcG9wYWdlLmMKLWluZGV4IGE5YTFjMDc0Yi4uMDk2Nzk3OWI4IDEwMDY0NAoraW5kZXgg
NjJjMDU5MjYuLmU4NWMxZjZmIDEwMDY0NAogLS0tIGEvc3JjL3JlcG9wYWdlLmMKICsrKyBiL3Ny
Yy9yZXBvcGFnZS5jCi1AQCAtNzc5LDggKzc3OSw4IEBAIHJlcG9wYWdlc3RvcmVfbG9hZF9wYWdl
X3JhbmdlKFJlcG9wYWdlc3RvcmUgKnN0b3JlLCB1bnNpZ25lZCBpbnQgcHN0YXJ0LCB1bnNpZ25l
CitAQCAtNzgxLDggKzc4MSw4IEBAIHJlcG9wYWdlc3RvcmVfbG9hZF9wYWdlX3JhbmdlKFJlcG9w
YWdlc3RvcmUgKnN0b3JlLCB1bnNpZ25lZCBpbnQgcHN0YXJ0LCB1bnNpZ25lCiAgCSAgaWYgKGNv
bXByZXNzZWQpCiAgCSAgICB7CiAgCSAgICAgIHVuc2lnbmVkIGludCBvdXRfbGVuOwpAQCAtNTAs
NyArNTAsNyBAQCBpbmRleCBhOWExYzA3NGIuLjA5Njc5NzliOCAxMDA2NDQKICAJICAgICAgICB7
CiAgI2lmZGVmIERFQlVHX1BBR0lORwogIAkgICAgICAgICAgZnByaW50ZihzdGRlcnIsICJjYW4n
dCBkZWNvbXByZXNzXG4iKTsKLUBAIC05NDcsOCArOTQ3LDggQEAgcmVwb3BhZ2VzdG9yZV9yZWFk
X29yX3NldHVwX3BhZ2VzKFJlcG9wYWdlc3RvcmUgKnN0b3JlLCBGSUxFICpmcCwgdW5zaWduZWQg
aW50IHAKK0BAIC05NTEsOCArOTUxLDggQEAgcmVwb3BhZ2VzdG9yZV9yZWFkX29yX3NldHVwX3Bh
Z2VzKFJlcG9wYWdlc3RvcmUgKnN0b3JlLCBGSUxFICpmcCwgdW5zaWduZWQgaW50IHAKICAJICAg
IH0KICAJICBpZiAoY29tcHJlc3NlZCkKICAJICAgIHsKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBl
cy1leHRlbmRlZC9saWJzb2x2L2xpYnNvbHZfMC43LjQxLmJiIGIvbWV0YS9yZWNpcGVzLWV4dGVu
ZGVkL2xpYnNvbHYvbGlic29sdl8wLjcuNDIuYmIKc2ltaWxhcml0eSBpbmRleCA5NiUKcmVuYW1l
IGZyb20gbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2xpYnNvbHYvbGlic29sdl8wLjcuNDEuYmIKcmVu
YW1lIHRvIG1ldGEvcmVjaXBlcy1leHRlbmRlZC9saWJzb2x2L2xpYnNvbHZfMC43LjQyLmJiCmlu
ZGV4IDY2OThiNjZiNjIuLjNiN2JjZWQ0Y2IgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1leHRl
bmRlZC9saWJzb2x2L2xpYnNvbHZfMC43LjQxLmJiCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRl
ZC9saWJzb2x2L2xpYnNvbHZfMC43LjQyLmJiCkBAIC0xMyw3ICsxMyw3IEBAIFNSQ19VUkkgPSAi
Z2l0Oi8vZ2l0aHViLmNvbS9vcGVuU1VTRS9saWJzb2x2LmdpdDticmFuY2g9bWFzdGVyO3Byb3Rv
Y29sPWh0dHBzO3RhCiAgICAgICAgICAgIGZpbGU6Ly9ydW4tcHRlc3QgXAogIgogCi1TUkNSRVYg
PSAiZmEzNTZkOTM1NDUwMzNhOTk2MmRmYTk5YzQ2ODVlNjI5OTkzMjkyMiIKK1NSQ1JFViA9ICIz
MjU2YjkzMzY2YjViODBkMjBkZDIwMGViM2ViMDEzNDc3YWVhNDhkIgogCiBVUFNUUkVBTV9DSEVD
S19HSVRUQUdSRUdFWCA9ICIoP1A8cHZlcj5cZCsoXC5cZCspKykiCiAKLS0gCjIuNDcuMQoK

--===============1177672380877962329==--
