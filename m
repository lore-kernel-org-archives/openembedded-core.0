Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29979.1798694806851783577
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 21:26:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=YRlBFx/u;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=eEPdOg3H;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2ca90a21b-661a7c84-4d2f-4067-b5e6-bba387c4ab4f-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1798694806;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=B6uIgnQDH8z3OBDmkupGhhdlYYwK0YFysnQwubheAIk=;
	b=YRlBFx/ubMS8plOXXKUIw6ol30QLQRvrek2pESM4HwmVTTT2PiZl/KhZyk1SQpTY
	MEV7KpPAcqvT+YVSV2UeMN1CLhKYaLynOtYtI0bLx3KSnsuAbXte/GlmuHZpyl75IMQ
	kWqOGv1ozPpYR0W09GTMe9rpPRY0mKAt4BWQblNU=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798694806;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=B6uIgnQDH8z3OBDmkupGhhdlYYwK0YFysnQwubheAIk=;
	b=eEPdOg3HlAwtKJHyf4dxK+qmBWJuMMWuTaRlvge+vJVWiDikY9vS/L6mbKh/r5w1
	I41CF1qHo4K4Etm1CIcjgQBMrrG5E6V7xWbZfgWzH48qsbqQk+NykUXeBdbROD1/Kd4
	N5Y2RKGJInqjTTN5G1H4v5I/nyIEMyvHTpimJZNg=
Content-Type: multipart/mixed; boundary="===============6319156588969721555=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Sumanth Gavini <sumanth.gavini@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] man-pages: upgrading to 6.21.1 SUCCEEDED
Message-ID: <010101a2ca90a21b-661a7c84-4d2f-4067-b5e6-bba387c4ab4f-000000@us-west-2.amazonses.com>
Date: Thu, 31 Dec 2026 05:26:46 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.31-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 05:26:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253873

--===============6319156588969721555==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *man-pages* to *6.21.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-man-pages-upgrade-6.21-6.21.1.patch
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
From 9c2944894f542910a302c4c554467d80a4271399 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Thu, 31 Dec 2026 05:22:24 +0000
Subject: [PATCH] man-pages: upgrade 6.21 -> 6.21.1

==================== Changes in man-pages-6.21.1 ==================
Released: 2026-12-30, Aldaya
-  src/bin/
   -  Fix a regression in git-bisect-rebase(1), which was introduced
      accidentally when adding the --onto= option.
---
 .../man-pages/{man-pages_6.21.bb => man-pages_6.21.1.bb}        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-extended/man-pages/{man-pages_6.21.bb => man-pages_6.21.1.bb} (96%)

diff --git a/meta/recipes-extended/man-pages/man-pages_6.21.bb b/meta/recipes-extended/man-pages/man-pages_6.21.1.bb
similarity index 96%
rename from meta/recipes-extended/man-pages/man-pages_6.21.bb
rename to meta/recipes-extended/man-pages/man-pages_6.21.1.bb
index 7c5d58939c..7b12b65e1c 100644
--- a/meta/recipes-extended/man-pages/man-pages_6.21.bb
+++ b/meta/recipes-extended/man-pages/man-pages_6.21.1.bb
@@ -20,7 +20,7 @@ LIC_FILES_CHKSUM = "file://README;md5=494f3aa5d486baf2068b41eb1eec4570 \
 SRC_URI = "${KERNELORG_MIRROR}/linux/docs/${BPN}/${BP}.tar.gz \
            "
 
-SRC_URI[sha256sum] = "3f6861ca2474b8e06264f3c9474a6bf06f6a8e55e3d95ac1227ce7d00cf3aa82"
+SRC_URI[sha256sum] = "f809d21b8422addcbf91703ebd9f57f616886a67302d929095260c930a8a79c7"
 
 inherit manpages lib_package
 
-- 
2.47.1


--===============6319156588969721555==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/man-pages: SRC_URI changed from "https://cdn.kernel.org/pub/linux/docs/man-pages/man-pages-6.21.tar.gz" to "https://cdn.kernel.org/pub/linux/docs/man-pages/man-pages-6.21.1.tar.gz"
packages/x86-64-v3-poky-linux/man-pages: PKGV changed from 6.21 [default] to 6.21.1 [default]
packages/x86-64-v3-poky-linux/man-pages: PV changed from "6.21" to "6.21.1"
packages/x86-64-v3-poky-linux/man-pages/man-pages-bin: PKGV changed from 6.21 [default] to 6.21.1 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-bin: PKGSIZE changed from 19668 to 20093 (+2%)
packages/x86-64-v3-poky-linux/man-pages/man-pages-bin: PV changed from "6.21" to "6.21.1"
packages/x86-64-v3-poky-linux/man-pages/man-pages-dbg: PKGV changed from 6.21 [default] to 6.21.1 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-dbg: PV changed from "6.21" to "6.21.1"
packages/x86-64-v3-poky-linux/man-pages/man-pages-dev: PKGV changed from 6.21 [default] to 6.21.1 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-dev: PV changed from "6.21" to "6.21.1"
packages/x86-64-v3-poky-linux/man-pages/man-pages-doc: PKGV changed from 6.21 [default] to 6.21.1 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-doc: PV changed from "6.21" to "6.21.1"
packages/x86-64-v3-poky-linux/man-pages/man-pages-locale: PKGV changed from 6.21 [default] to 6.21.1 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-locale: PV changed from "6.21" to "6.21.1"
packages/x86-64-v3-poky-linux/man-pages/man-pages-src: PKGV changed from 6.21 [default] to 6.21.1 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-src: PV changed from "6.21" to "6.21.1"
packages/x86-64-v3-poky-linux/man-pages/man-pages-staticdev: PKGV changed from 6.21 [default] to 6.21.1 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages-staticdev: PV changed from "6.21" to "6.21.1"
packages/x86-64-v3-poky-linux/man-pages/man-pages: PKGV changed from 6.21 [default] to 6.21.1 [default]
packages/x86-64-v3-poky-linux/man-pages/man-pages: PKGSIZE changed from 7926949 to 7930067 (+0%)
packages/x86-64-v3-poky-linux/man-pages/man-pages: PV changed from "6.21" to "6.21.1"

--===============6319156588969721555==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="man-pages-changelog.txt"

==================== Changes in man-pages-6.21.1 ==================
Released: 2026-12-30, Aldaya
-  src/bin/
   -  Fix a regression in git-bisect-rebase(1), which was introduced
      accidentally when adding the --onto= option.

--===============6319156588969721555==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-man-pages-upgrade-6.21-6.21.1.patch"

RnJvbSA5YzI5NDQ4OTRmNTQyOTEwYTMwMmM0YzU1NDQ2N2Q4MGE0MjcxMzk5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFRodSwgMzEgRGVjIDIwMjYgMDU6MjI6MjQgKzAwMDAKU3ViamVjdDogW1BBVENIXSBt
YW4tcGFnZXM6IHVwZ3JhZGUgNi4yMSAtPiA2LjIxLjEKCj09PT09PT09PT09PT09PT09PT09IENo
YW5nZXMgaW4gbWFuLXBhZ2VzLTYuMjEuMSA9PT09PT09PT09PT09PT09PT0KUmVsZWFzZWQ6IDIw
MjYtMTItMzAsIEFsZGF5YQotICBzcmMvYmluLwogICAtICBGaXggYSByZWdyZXNzaW9uIGluIGdp
dC1iaXNlY3QtcmViYXNlKDEpLCB3aGljaCB3YXMgaW50cm9kdWNlZAogICAgICBhY2NpZGVudGFs
bHkgd2hlbiBhZGRpbmcgdGhlIC0tb250bz0gb3B0aW9uLgotLS0KIC4uLi9tYW4tcGFnZXMve21h
bi1wYWdlc182LjIxLmJiID0+IG1hbi1wYWdlc182LjIxLjEuYmJ9ICAgICAgICB8IDIgKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQogcmVuYW1lIG1ldGEv
cmVjaXBlcy1leHRlbmRlZC9tYW4tcGFnZXMve21hbi1wYWdlc182LjIxLmJiID0+IG1hbi1wYWdl
c182LjIxLjEuYmJ9ICg5NiUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL21h
bi1wYWdlcy9tYW4tcGFnZXNfNi4yMS5iYiBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9tYW4tcGFn
ZXMvbWFuLXBhZ2VzXzYuMjEuMS5iYgpzaW1pbGFyaXR5IGluZGV4IDk2JQpyZW5hbWUgZnJvbSBt
ZXRhL3JlY2lwZXMtZXh0ZW5kZWQvbWFuLXBhZ2VzL21hbi1wYWdlc182LjIxLmJiCnJlbmFtZSB0
byBtZXRhL3JlY2lwZXMtZXh0ZW5kZWQvbWFuLXBhZ2VzL21hbi1wYWdlc182LjIxLjEuYmIKaW5k
ZXggN2M1ZDU4OTM5Yy4uN2IxMmI2NWUxYyAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVu
ZGVkL21hbi1wYWdlcy9tYW4tcGFnZXNfNi4yMS5iYgorKysgYi9tZXRhL3JlY2lwZXMtZXh0ZW5k
ZWQvbWFuLXBhZ2VzL21hbi1wYWdlc182LjIxLjEuYmIKQEAgLTIwLDcgKzIwLDcgQEAgTElDX0ZJ
TEVTX0NIS1NVTSA9ICJmaWxlOi8vUkVBRE1FO21kNT00OTRmM2FhNWQ0ODZiYWYyMDY4YjQxZWIx
ZWVjNDU3MCBcCiBTUkNfVVJJID0gIiR7S0VSTkVMT1JHX01JUlJPUn0vbGludXgvZG9jcy8ke0JQ
Tn0vJHtCUH0udGFyLmd6IFwKICAgICAgICAgICAgIgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAi
M2Y2ODYxY2EyNDc0YjhlMDYyNjRmM2M5NDc0YTZiZjA2ZjZhOGU1NWUzZDk1YWMxMjI3Y2U3ZDAw
Y2YzYWE4MiIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICJmODA5ZDIxYjg0MjJhZGRjYmY5MTcwM2Vi
ZDlmNTdmNjE2ODg2YTY3MzAyZDkyOTA5NTI2MGM5MzBhOGE3OWM3IgogCiBpbmhlcml0IG1hbnBh
Z2VzIGxpYl9wYWNrYWdlCiAKLS0gCjIuNDcuMQoK

--===============6319156588969721555==--
