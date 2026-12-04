Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3172.1796407234789942825
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=dk7X6Sy5;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Kbk4+Eum;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a24237535a-e0dfc5f1-866e-49f9-9ca5-477fd56fe838-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407251;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=CsIzguj7vLZBd7pMXcEYNQmkG1UNiATRDqkLqeIPwj4=;
	b=dk7X6Sy5N7W6Zsjp2dvOYE/H1R1ufvHGkMLT9zCXy2v/mrmJKY46lOWkRKbzXSyj
	OGmA1T3iLRsIcEKCVsY0e5lK1RID9JuaEip+g1yiOqrMgWSVpyxS1x3s9K1LANZxhhi
	YDxL6jsOlomx6S1cK8i5aV4YABR8MX/BLidLun8A=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407251;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=CsIzguj7vLZBd7pMXcEYNQmkG1UNiATRDqkLqeIPwj4=;
	b=Kbk4+EumiQ0mx7q62JoB5fxdO8G6DPSuH4MbMEL1Ds9zGVpRKIDoPj4ULGK4Htau
	41JuC/Yic9dp46vsv4ENXUCCKB6BrDnbuSQj8h/Vwf5q343L2pMbDjQKFNIYwBOQrgM
	IBGhDQHE+dtxM6iNq34KKGAbCrd/RHxSk82h5rCw=
Content-Type: multipart/mixed; boundary="===============7776952939570745864=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] gtk-doc: upgrading to 1.37.1 SUCCEEDED
Message-ID: <010101a24237535a-e0dfc5f1-866e-49f9-9ca5-477fd56fe838-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:51 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252070

--===============7776952939570745864==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *gtk-doc* to *1.37.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-gtk-doc-upgrade-1.37.0-1.37.1.patch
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
From d9d1f46c8128cafb0676ede96352a19415e846e3 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 15:46:43 +0000
Subject: [PATCH] gtk-doc: upgrade 1.37.0 -> 1.37.1

GTK-Doc 1.37.1, 2026-11-30
==========================
- mkdb: Escape <> characters in annotations.
- Translation updates.
---
 .../0001-Do-not-hardocode-paths-to-perl-python-in-scripts.patch | 2 +-
 meta/recipes-gnome/gtk-doc/files/no-clobber.patch               | 2 +-
 meta/recipes-gnome/gtk-doc/files/pkg-config-native.patch        | 2 +-
 .../gtk-doc/{gtk-doc_1.37.0.bb => gtk-doc_1.37.1.bb}            | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)
 rename meta/recipes-gnome/gtk-doc/{gtk-doc_1.37.0.bb => gtk-doc_1.37.1.bb} (94%)

diff --git a/meta/recipes-gnome/gtk-doc/files/0001-Do-not-hardocode-paths-to-perl-python-in-scripts.patch b/meta/recipes-gnome/gtk-doc/files/0001-Do-not-hardocode-paths-to-perl-python-in-scripts.patch
index 1203b7e6ce..d791a53028 100644
--- a/meta/recipes-gnome/gtk-doc/files/0001-Do-not-hardocode-paths-to-perl-python-in-scripts.patch
+++ b/meta/recipes-gnome/gtk-doc/files/0001-Do-not-hardocode-paths-to-perl-python-in-scripts.patch
@@ -1,4 +1,4 @@
-From e069b394874be4a8ce55ee0e50b08deb5633b358 Mon Sep 17 00:00:00 2001
+From 0ddfe60ebeec7c12687c8af49cae178d2e126ad4 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Wed, 31 Aug 2016 16:44:46 +0300
 Subject: [PATCH] Do not hardocode paths to perl/python in scripts.
diff --git a/meta/recipes-gnome/gtk-doc/files/no-clobber.patch b/meta/recipes-gnome/gtk-doc/files/no-clobber.patch
index 6c92920b55..a17548787e 100644
--- a/meta/recipes-gnome/gtk-doc/files/no-clobber.patch
+++ b/meta/recipes-gnome/gtk-doc/files/no-clobber.patch
@@ -1,4 +1,4 @@
-From b2607b8ed3a3468fe3bae3b24577406feca1004f Mon Sep 17 00:00:00 2001
+From 6ea214baa029f75ce1011f4bb6e902c7bec9de22 Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@intel.com>
 Date: Wed, 21 Mar 2018 14:47:29 +0000
 Subject: [PATCH] gtk-doc: don't regenerate gtk-doc in do_install
diff --git a/meta/recipes-gnome/gtk-doc/files/pkg-config-native.patch b/meta/recipes-gnome/gtk-doc/files/pkg-config-native.patch
index a3bef8af8e..bcd2362983 100644
--- a/meta/recipes-gnome/gtk-doc/files/pkg-config-native.patch
+++ b/meta/recipes-gnome/gtk-doc/files/pkg-config-native.patch
@@ -1,4 +1,4 @@
-From 2d704126396de04b99a4090e1f36ef7479748a81 Mon Sep 17 00:00:00 2001
+From 41582aaa59d27b05017f9fdde6eb42e224a945aa Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@intel.com>
 Date: Mon, 5 Sep 2016 22:25:44 +0100
 Subject: [PATCH] Use native pkg-config when looking for gtk-doc.
diff --git a/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.0.bb b/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.1.bb
similarity index 94%
rename from meta/recipes-gnome/gtk-doc/gtk-doc_1.37.0.bb
rename to meta/recipes-gnome/gtk-doc/gtk-doc_1.37.1.bb
index 52746a01f1..af17353927 100644
--- a/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.0.bb
+++ b/meta/recipes-gnome/gtk-doc/gtk-doc_1.37.1.bb
@@ -15,7 +15,7 @@ PACKAGECONFIG[tests] = "-Dtests=true,-Dtests=false,glib-2.0"
 
 EXTRA_OEMESON = "-Dyelp_manual=false -Dcheck_runtime_deps=false"
 
-SRC_URI[archive.sha256sum] = "2facfb530ddcd20c03ed4758ef934e832626c393e2cacd23fc1249b7ed0e4246"
+SRC_URI[archive.sha256sum] = "2dfab35ba4568b979590af2a7694714ed964bffff0ae0e22a1b64e8d73ddbae0"
 SRC_URI += "file://0001-Do-not-hardocode-paths-to-perl-python-in-scripts.patch \
            file://no-clobber.patch \
            "
-- 
2.47.1


--===============7776952939570745864==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="gtk-doc-changelog.txt"

GTK-Doc 1.37.1, 2026-11-30
==========================
- mkdb: Escape <> characters in annotations.
- Translation updates.

--===============7776952939570745864==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-gtk-doc-upgrade-1.37.0-1.37.1.patch"

RnJvbSBkOWQxZjQ2YzgxMjhjYWZiMDY3NmVkZTk2MzUyYTE5NDE1ZTg0NmUzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNTo0Njo0MyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGd0
ay1kb2M6IHVwZ3JhZGUgMS4zNy4wIC0+IDEuMzcuMQoKR1RLLURvYyAxLjM3LjEsIDIwMjYtMTEt
MzAKPT09PT09PT09PT09PT09PT09PT09PT09PT0KLSBta2RiOiBFc2NhcGUgPD4gY2hhcmFjdGVy
cyBpbiBhbm5vdGF0aW9ucy4KLSBUcmFuc2xhdGlvbiB1cGRhdGVzLgotLS0KIC4uLi8wMDAxLURv
LW5vdC1oYXJkb2NvZGUtcGF0aHMtdG8tcGVybC1weXRob24taW4tc2NyaXB0cy5wYXRjaCB8IDIg
Ky0KIG1ldGEvcmVjaXBlcy1nbm9tZS9ndGstZG9jL2ZpbGVzL25vLWNsb2JiZXIucGF0Y2ggICAg
ICAgICAgICAgICB8IDIgKy0KIG1ldGEvcmVjaXBlcy1nbm9tZS9ndGstZG9jL2ZpbGVzL3BrZy1j
b25maWctbmF0aXZlLnBhdGNoICAgICAgICB8IDIgKy0KIC4uLi9ndGstZG9jL3tndGstZG9jXzEu
MzcuMC5iYiA9PiBndGstZG9jXzEuMzcuMS5iYn0gICAgICAgICAgICB8IDIgKy0KIDQgZmlsZXMg
Y2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQogcmVuYW1lIG1ldGEvcmVj
aXBlcy1nbm9tZS9ndGstZG9jL3tndGstZG9jXzEuMzcuMC5iYiA9PiBndGstZG9jXzEuMzcuMS5i
Yn0gKDk0JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZ25vbWUvZ3RrLWRvYy9maWxlcy8w
MDAxLURvLW5vdC1oYXJkb2NvZGUtcGF0aHMtdG8tcGVybC1weXRob24taW4tc2NyaXB0cy5wYXRj
aCBiL21ldGEvcmVjaXBlcy1nbm9tZS9ndGstZG9jL2ZpbGVzLzAwMDEtRG8tbm90LWhhcmRvY29k
ZS1wYXRocy10by1wZXJsLXB5dGhvbi1pbi1zY3JpcHRzLnBhdGNoCmluZGV4IDEyMDNiN2U2Y2Uu
LmQ3OTFhNTMwMjggMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1nbm9tZS9ndGstZG9jL2ZpbGVz
LzAwMDEtRG8tbm90LWhhcmRvY29kZS1wYXRocy10by1wZXJsLXB5dGhvbi1pbi1zY3JpcHRzLnBh
dGNoCisrKyBiL21ldGEvcmVjaXBlcy1nbm9tZS9ndGstZG9jL2ZpbGVzLzAwMDEtRG8tbm90LWhh
cmRvY29kZS1wYXRocy10by1wZXJsLXB5dGhvbi1pbi1zY3JpcHRzLnBhdGNoCkBAIC0xLDQgKzEs
NCBAQAotRnJvbSBlMDY5YjM5NDg3NGJlNGE4Y2U1NWVlMGU1MGIwOGRlYjU2MzNiMzU4IE1vbiBT
ZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSAwZGRmZTYwZWJlZWM3YzEyNjg3YzhhZjQ5Y2FlMTc4
ZDJlMTI2YWQ0IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogQWxleGFuZGVyIEthbmF2
aW4gPGFsZXgua2FuYXZpbkBnbWFpbC5jb20+CiBEYXRlOiBXZWQsIDMxIEF1ZyAyMDE2IDE2OjQ0
OjQ2ICswMzAwCiBTdWJqZWN0OiBbUEFUQ0hdIERvIG5vdCBoYXJkb2NvZGUgcGF0aHMgdG8gcGVy
bC9weXRob24gaW4gc2NyaXB0cy4KZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1nbm9tZS9ndGst
ZG9jL2ZpbGVzL25vLWNsb2JiZXIucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZ25vbWUvZ3RrLWRvYy9m
aWxlcy9uby1jbG9iYmVyLnBhdGNoCmluZGV4IDZjOTI5MjBiNTUuLmExNzU0ODc4N2UgMTAwNjQ0
Ci0tLSBhL21ldGEvcmVjaXBlcy1nbm9tZS9ndGstZG9jL2ZpbGVzL25vLWNsb2JiZXIucGF0Y2gK
KysrIGIvbWV0YS9yZWNpcGVzLWdub21lL2d0ay1kb2MvZmlsZXMvbm8tY2xvYmJlci5wYXRjaApA
QCAtMSw0ICsxLDQgQEAKLUZyb20gYjI2MDdiOGVkM2EzNDY4ZmUzYmFlM2IyNDU3NzQwNmZlY2Ex
MDA0ZiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gNmVhMjE0YmFhMDI5Zjc1Y2UxMDEx
ZjRiYjZlOTAyYzdiZWM5ZGUyMiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IFJvc3Mg
QnVydG9uIDxyb3NzLmJ1cnRvbkBpbnRlbC5jb20+CiBEYXRlOiBXZWQsIDIxIE1hciAyMDE4IDE0
OjQ3OjI5ICswMDAwCiBTdWJqZWN0OiBbUEFUQ0hdIGd0ay1kb2M6IGRvbid0IHJlZ2VuZXJhdGUg
Z3RrLWRvYyBpbiBkb19pbnN0YWxsCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZ25vbWUvZ3Rr
LWRvYy9maWxlcy9wa2ctY29uZmlnLW5hdGl2ZS5wYXRjaCBiL21ldGEvcmVjaXBlcy1nbm9tZS9n
dGstZG9jL2ZpbGVzL3BrZy1jb25maWctbmF0aXZlLnBhdGNoCmluZGV4IGEzYmVmOGFmOGUuLmJj
ZDIzNjI5ODMgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1nbm9tZS9ndGstZG9jL2ZpbGVzL3Br
Zy1jb25maWctbmF0aXZlLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1nbm9tZS9ndGstZG9jL2Zp
bGVzL3BrZy1jb25maWctbmF0aXZlLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSAyZDcwNDEy
NjM5NmRlMDRiOTlhNDA5MGUxZjM2ZWY3NDc5NzQ4YTgxIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAw
MQorRnJvbSA0MTU4MmFhYTU5ZDI3YjA1MDE3ZjlmZGRlNmViNDJlMjI0YTk0NWFhIE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQogRnJvbTogUm9zcyBCdXJ0b24gPHJvc3MuYnVydG9uQGludGVsLmNv
bT4KIERhdGU6IE1vbiwgNSBTZXAgMjAxNiAyMjoyNTo0NCArMDEwMAogU3ViamVjdDogW1BBVENI
XSBVc2UgbmF0aXZlIHBrZy1jb25maWcgd2hlbiBsb29raW5nIGZvciBndGstZG9jLgpkaWZmIC0t
Z2l0IGEvbWV0YS9yZWNpcGVzLWdub21lL2d0ay1kb2MvZ3RrLWRvY18xLjM3LjAuYmIgYi9tZXRh
L3JlY2lwZXMtZ25vbWUvZ3RrLWRvYy9ndGstZG9jXzEuMzcuMS5iYgpzaW1pbGFyaXR5IGluZGV4
IDk0JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZ25vbWUvZ3RrLWRvYy9ndGstZG9jXzEuMzcu
MC5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWdub21lL2d0ay1kb2MvZ3RrLWRvY18xLjM3LjEu
YmIKaW5kZXggNTI3NDZhMDFmMS4uYWYxNzM1MzkyNyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVz
LWdub21lL2d0ay1kb2MvZ3RrLWRvY18xLjM3LjAuYmIKKysrIGIvbWV0YS9yZWNpcGVzLWdub21l
L2d0ay1kb2MvZ3RrLWRvY18xLjM3LjEuYmIKQEAgLTE1LDcgKzE1LDcgQEAgUEFDS0FHRUNPTkZJ
R1t0ZXN0c10gPSAiLUR0ZXN0cz10cnVlLC1EdGVzdHM9ZmFsc2UsZ2xpYi0yLjAiCiAKIEVYVFJB
X09FTUVTT04gPSAiLUR5ZWxwX21hbnVhbD1mYWxzZSAtRGNoZWNrX3J1bnRpbWVfZGVwcz1mYWxz
ZSIKIAotU1JDX1VSSVthcmNoaXZlLnNoYTI1NnN1bV0gPSAiMmZhY2ZiNTMwZGRjZDIwYzAzZWQ0
NzU4ZWY5MzRlODMyNjI2YzM5M2UyY2FjZDIzZmMxMjQ5YjdlZDBlNDI0NiIKK1NSQ19VUklbYXJj
aGl2ZS5zaGEyNTZzdW1dID0gIjJkZmFiMzViYTQ1NjhiOTc5NTkwYWYyYTc2OTQ3MTRlZDk2NGJm
ZmZmMGFlMGUyMmExYjY0ZThkNzNkZGJhZTAiCiBTUkNfVVJJICs9ICJmaWxlOi8vMDAwMS1Eby1u
b3QtaGFyZG9jb2RlLXBhdGhzLXRvLXBlcmwtcHl0aG9uLWluLXNjcmlwdHMucGF0Y2ggXAogICAg
ICAgICAgICBmaWxlOi8vbm8tY2xvYmJlci5wYXRjaCBcCiAgICAgICAgICAgICIKLS0gCjIuNDcu
MQoK

--===============7776952939570745864==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc-dbg: PKGV changed from 1.37.0 [default] to 1.37.1 [default]
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc-dbg: PV changed from "1.37.0" to "1.37.1"
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc-dev: PKGV changed from 1.37.0 [default] to 1.37.1 [default]
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc-dev: PV changed from "1.37.0" to "1.37.1"
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc-doc: PKGSIZE changed from 525317 to 525535 (+0%)
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc-doc: PKGV changed from 1.37.0 [default] to 1.37.1 [default]
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc-doc: PV changed from "1.37.0" to "1.37.1"
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc-locale: PKGV changed from 1.37.0 [default] to 1.37.1 [default]
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc-locale: PV changed from "1.37.0" to "1.37.1"
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc-src: PKGV changed from 1.37.0 [default] to 1.37.1 [default]
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc-src: PV changed from "1.37.0" to "1.37.1"
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc-staticdev: PKGV changed from 1.37.0 [default] to 1.37.1 [default]
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc-staticdev: PV changed from "1.37.0" to "1.37.1"
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc: PKGV changed from 1.37.0 [default] to 1.37.1 [default]
packages/x86-64-v3-poky-linux/gtk-doc/gtk-doc: PV changed from "1.37.0" to "1.37.1"
packages/x86-64-v3-poky-linux/gtk-doc: PKGV changed from 1.37.0 [default] to 1.37.1 [default]
packages/x86-64-v3-poky-linux/gtk-doc: PV changed from "1.37.0" to "1.37.1"
packages/x86-64-v3-poky-linux/gtk-doc: SRC_URI changed from "https://download.gnome.org/sources//gtk-doc/1.37/gtk-doc-1.37.0.tar.xz;name=archive file://0001-Do-not-hardocode-paths-to-perl-python-in-scripts.patch file://no-clobber.patch" to "https://download.gnome.org/sources//gtk-doc/1.37/gtk-doc-1.37.1.tar.xz;name=archive file://0001-Do-not-hardocode-paths-to-perl-python-in-scripts.patch file://no-clobber.patch"
Changes to packages/x86_64-linux/gawk-native (sysroot):
  /usr/bin/gawk-5.4.2 moved to /usr/bin/gawk-5.4.1
  /usr/share/awk/gensub2.awk was removed

--===============7776952939570745864==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

Changes to packages/x86_64-linux/gawk-native (sysroot):
  /usr/bin/gawk-5.4.2 moved to /usr/bin/gawk-5.4.1
  /usr/share/awk/gensub2.awk was removed

--===============7776952939570745864==--
